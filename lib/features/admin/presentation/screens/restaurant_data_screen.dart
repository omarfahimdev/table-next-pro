import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/app_haptics.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../business/domain/entities/business.dart';
import '../../data/admin_service.dart';
import '../../domain/entities/restaurant_backup.dart';
import '../../domain/entities/restaurant_data.dart';
import '../../domain/services/backup_codec.dart';
import '../controllers/restaurant_data_providers.dart';
import '../widgets/admin_confirm_dialog.dart';
import '../widgets/data_scope_view.dart';
import '../widgets/restore_options.dart';

/// Super admin tools for one restaurant's records: see what is stored, clear
/// it, download a backup and restore one.
class RestaurantDataScreen extends ConsumerStatefulWidget {
  const RestaurantDataScreen({super.key, required this.businessId});

  final String businessId;

  @override
  ConsumerState<RestaurantDataScreen> createState() =>
      _RestaurantDataScreenState();
}

class _RestaurantDataScreenState extends ConsumerState<RestaurantDataScreen> {
  DataOperationController get _operations =>
      ref.read(dataOperationControllerProvider.notifier);

  // ------------------------------------------------------------- actions

  Future<void> _clear(
    Business business,
    Set<DataScope> scopes,
    RestaurantDataCounts counts,
  ) async {
    final all = scopes.length == DataScope.values.length;
    final count = scopes.fold<int>(0, (sum, s) => sum + counts.of(s));
    final l10n = context.l10n;
    final name = all ? null : scopes.single.label(context);

    final confirmed = await showAdminConfirmDialog(
      context,
      title: all ? l10n.dataClearAllTitle : l10n.dataClearScopeTitle(name!),
      message: all
          ? l10n.dataClearAllMessage(business.name)
          : l10n.dataClearScopeMessage(
              l10n.dataRecordsCount(count),
              business.name,
            ),
      confirmLabel: l10n.dataDeletePermanently,
      typeToConfirm: all ? business.name : null,
    );
    if (!confirmed || !mounted) return;

    try {
      await _operations.clear(business, scopes);
      AppHaptics.commit();
      if (mounted) {
        context.showSnack(
          all ? l10n.dataClearedAll : l10n.dataCleared(name!),
        );
      }
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _backup(Business business) async {
    try {
      final bytes = await _operations.backup(business);
      if (!mounted) return;
      final saved = await FilePicker.saveFile(
        fileName: BackupCodec.fileName(business.name, DateTime.now()),
        bytes: bytes,
        mimeType: 'application/json',
        dialogTitle: context.l10n.dataBackupDownload,
      );
      if (saved != null && mounted) {
        AppHaptics.commit();
        context.showSnack(context.l10n.dataBackupSaved);
      }
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _restore(Business business) async {
    final BackupEnvelope backup;
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['json'],
        dialogTitle: context.l10n.dataRestoreChoose,
      );
      if (file == null || !mounted) return;

      final length = await file.length();
      if (length != null && length > BackupCodec.maxBytes) {
        if (mounted) _showBackupProblem(BackupFailure.tooLarge);
        return;
      }
      final result = await compute(_decodeBackup, await file.readAsBytes());
      if (!mounted) return;
      switch (result) {
        case BackupFormatException(:final failure):
          _showBackupProblem(failure);
          return;
        case BackupEnvelope():
          backup = result;
        default:
          return;
      }
    } catch (e) {
      if (mounted) context.showError(e);
      return;
    }

    final mode = ValueNotifier(RestoreMode.replace);
    try {
      final confirmed = await showAdminConfirmDialog(
        context,
        title: context.l10n.dataRestorePreviewTitle,
        message: context.l10n.dataRestorePreviewMessage(business.name),
        confirmLabel: context.l10n.dataRestoreButton,
        content: RestoreOptions(
          backup: backup,
          targetBusinessId: business.id,
          targetBusinessName: business.name,
          mode: mode,
        ),
      );
      if (!confirmed || !mounted) return;

      final result = await _operations.restore(business, backup, mode.value);
      AppHaptics.commit();
      if (mounted) {
        context.showSnack(
          result.removed > 0
              ? context.l10n.dataRestoredAndRemoved(
                  result.written,
                  result.removed,
                )
              : context.l10n.dataRestored(result.written),
        );
      }
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      mode.dispose();
    }
  }

  void _showBackupProblem(BackupFailure failure) {
    final l10n = context.l10n;
    context.showSnack(switch (failure) {
      BackupFailure.notABackup => l10n.dataBackupNotABackup,
      BackupFailure.newerVersion => l10n.dataBackupNewerVersion,
      BackupFailure.corrupted => l10n.dataBackupCorrupted,
      BackupFailure.invalid => l10n.dataBackupInvalid,
      BackupFailure.tooLarge => l10n.dataBackupTooLarge,
    }, error: true);
  }

  // --------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    final businesses = ref.watch(adminBusinessesProvider);
    final busy = ref.watch(dataOperationControllerProvider).isRunning;

    // A running operation must not be abandoned halfway.
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.adminDataTitle)),
        body: SafeArea(
          child: businesses.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => ErrorState(
              error: e,
              onRetry: () => ref.invalidate(adminBusinessesProvider),
            ),
            data: (all) {
              final business = all
                  .where((b) => b.id == widget.businessId)
                  .firstOrNull;
              if (business == null) {
                return EmptyState(
                  icon: Icons.storefront_outlined,
                  title: context.l10n.theRequestedRecordWasNotFound,
                );
              }
              return _Content(
                business: business,
                onClear: (scopes, counts) => _clear(business, scopes, counts),
                onBackup: () => _backup(business),
                onRestore: () => _restore(business),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Runs in a background isolate. Returns the failure as a value so it
/// crosses the isolate boundary intact.
Object _decodeBackup(Uint8List bytes) {
  try {
    return BackupCodec.decode(bytes);
  } on BackupFormatException catch (e) {
    return e;
  }
}

class _Content extends ConsumerWidget {
  const _Content({
    required this.business,
    required this.onClear,
    required this.onBackup,
    required this.onRestore,
  });

  final Business business;
  final void Function(Set<DataScope> scopes, RestaurantDataCounts counts)
  onClear;
  final VoidCallback onBackup;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counts = ref.watch(restaurantDataCountsProvider(business.id));
    final operation = ref.watch(dataOperationControllerProvider);
    final busy = operation.isRunning;
    final padding = context.pagePadding;

    final backupCard = SectionCard(
      icon: Icons.download_rounded,
      title: context.l10n.dataBackupTitle,
      subtitle: context.l10n.dataBackupSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.dataBackupIncludes,
            style: context.text.bodySmall?.copyWith(
              color: context.palette.textMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: busy ? null : onBackup,
            icon: const Icon(Icons.download_rounded),
            label: Text(context.l10n.dataBackupDownload),
          ),
        ],
      ),
    );

    final restoreCard = SectionCard(
      icon: Icons.upload_file_rounded,
      title: context.l10n.dataRestoreTitle,
      subtitle: context.l10n.dataRestoreSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.dataRestoreExplain,
            style: context.text.bodySmall?.copyWith(
              color: context.palette.textMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          OutlinedButton.icon(
            onPressed: busy ? null : onRestore,
            icon: const Icon(Icons.upload_file_rounded),
            label: Text(context.l10n.dataRestoreChoose),
          ),
        ],
      ),
    );

    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(
        padding.left,
        AppSpacing.lg,
        padding.right,
        48,
      ),
      children: [
        MaxWidthBox(
          maxWidth: 860,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(business.name, style: context.text.titleLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                context.l10n.dataIntro,
                style: context.text.bodyMedium?.copyWith(
                  color: context.palette.textMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (busy) ...[
                _ProgressCard(progress: operation.progress!),
                const SizedBox(height: AppSpacing.lg),
              ],
              SectionCard(
                icon: Icons.storage_rounded,
                title: context.l10n.dataOverviewTitle,
                subtitle: context.l10n.dataOverviewSubtitle,
                trailing: IconButton(
                  tooltip: context.l10n.refresh,
                  onPressed: busy
                      ? null
                      : () => ref.invalidate(
                          restaurantDataCountsProvider(business.id),
                        ),
                  icon: const Icon(Icons.refresh_rounded),
                ),
                child: counts.when(
                  skipLoadingOnRefresh: false,
                  loading: () => const _CountsSkeleton(),
                  error: (e, _) => ErrorState(
                    error: e,
                    onRetry: () => ref.invalidate(
                      restaurantDataCountsProvider(business.id),
                    ),
                  ),
                  data: (data) => _CountsTable(
                    counts: data,
                    busy: busy,
                    onClear: (scope) => onClear({scope}, data),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 640) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        backupCard,
                        const SizedBox(height: AppSpacing.lg),
                        restoreCard,
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: backupCard),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(child: restoreCard),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              _DangerZone(
                busy: busy,
                disabled: counts.maybeWhen(
                  data: (c) => c.isEmpty,
                  orElse: () => true,
                ),
                onClearAll: () {
                  final data = counts.value;
                  if (data != null) onClear(DataScope.values.toSet(), data);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CountsTable extends StatelessWidget {
  const _CountsTable({
    required this.counts,
    required this.busy,
    required this.onClear,
  });

  final RestaurantDataCounts counts;
  final bool busy;
  final ValueChanged<DataScope> onClear;

  @override
  Widget build(BuildContext context) {
    if (counts.isEmpty) {
      return EmptyState(
        compact: true,
        icon: Icons.inbox_outlined,
        title: context.l10n.dataEmptyTitle,
        message: context.l10n.dataEmptyMessage,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final scope in DataScope.values) ...[
          _ScopeRow(
            scope: scope,
            count: counts.of(scope),
            busy: busy,
            onClear: () => onClear(scope),
          ),
          const Divider(height: 1),
        ],
        const SizedBox(height: AppSpacing.md),
        Semantics(
          liveRegion: true,
          child: Text(
            context.l10n.dataTotalRecords(counts.total),
            style: context.text.bodySmall?.copyWith(
              color: context.palette.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _ScopeRow extends StatelessWidget {
  const _ScopeRow({
    required this.scope,
    required this.count,
    required this.busy,
    required this.onClear,
  });

  final DataScope scope;
  final int count;
  final bool busy;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final label = scope.label(context);
    final muted = context.palette.textMuted;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          Icon(scope.icon, color: muted),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.text.titleSmall),
                Text(
                  scope.hint(context),
                  style: context.text.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            Formatters.number(count),
            style: context.text.titleSmall?.copyWith(
              color: count == 0 ? muted : null,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Tooltip(
            message: context.l10n.dataClearScopeAction(label),
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: context.palette.danger,
              ),
              onPressed: busy || count == 0 ? null : onClear,
              child: Text(context.l10n.clear),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountsSkeleton extends StatelessWidget {
  const _CountsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < DataScope.values.length; i++)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Row(
              children: [
                SkeletonBox(width: 24, height: 24),
                SizedBox(width: AppSpacing.md),
                Expanded(child: SkeletonBox(height: 32)),
                SizedBox(width: AppSpacing.md),
                SkeletonBox(width: 48, height: 20),
              ],
            ),
          ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.progress});

  final DataProgress progress;

  @override
  Widget build(BuildContext context) {
    final fraction = progress.fraction;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    progress.task.label(context),
                    style: context.text.titleSmall,
                  ),
                ),
              ),
              if (fraction != null)
                Text(
                  '${(fraction * 100).round()}%',
                  style: context.text.labelLarge,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          LinearProgressIndicator(value: fraction),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.l10n.dataProgressKeepOpen,
            style: context.text.bodySmall?.copyWith(
              color: context.palette.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _DangerZone extends StatelessWidget {
  const _DangerZone({
    required this.busy,
    required this.disabled,
    required this.onClearAll,
  });

  final bool busy;
  final bool disabled;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final danger = context.palette.danger;
    return AppCard(
      borderColor: danger.withValues(alpha: 0.5),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: danger),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.dataDangerTitle,
                  style: context.text.titleSmall?.copyWith(color: danger),
                ),
                Text(
                  context.l10n.dataDangerSubtitle,
                  style: context.text.bodySmall?.copyWith(
                    color: context.palette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: danger,
              side: BorderSide(color: danger.withValues(alpha: 0.6)),
            ),
            onPressed: busy || disabled ? null : onClearAll,
            child: Text(context.l10n.dataClearAllButton),
          ),
        ],
      ),
    );
  }
}
