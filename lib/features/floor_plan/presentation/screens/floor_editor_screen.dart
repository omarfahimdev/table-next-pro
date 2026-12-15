import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/services/device_settings.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/domain/entities/user_role.dart';
import '../../../auth/presentation/controllers/session_controller.dart';
import '../../data/repositories/floor_repository_impl.dart';
import '../../domain/entities/floor_area.dart';
import '../controllers/floor_editor_controller.dart';
import '../controllers/floor_providers.dart';
import '../widgets/editor_panels.dart';
import '../widgets/floor_canvas.dart';
import '../widgets/floor_element_views.dart';
import '../widgets/floor_selector.dart';

/// Drag & drop floor plan designer: tables (round / rectangle / square with
/// chair counts) and structures (kitchen, bar, register, walls ...).
class FloorEditorScreen extends ConsumerStatefulWidget {
  const FloorEditorScreen({super.key});

  @override
  ConsumerState<FloorEditorScreen> createState() => _FloorEditorScreenState();
}

class _FloorEditorScreenState extends ConsumerState<FloorEditorScreen> {
  final _canvasKey = GlobalKey<FloorCanvasState>();
  final _transform = TransformationController();

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _syncFromRemote() {
    final editor = ref.read(floorEditorControllerProvider);
    if (editor.dirty || editor.saving) return;
    final floor = ref.read(activeFloorProvider);
    final elements = ref.read(floorElementsProvider).value;
    if (floor == null || elements == null) return;
    ref.read(floorEditorControllerProvider.notifier).load(floor, elements);
  }

  Future<bool> _confirmDiscard() async {
    if (!ref.read(floorEditorControllerProvider).dirty) return true;
    return showConfirmDialog(
      context,
      title: context.l10n.discardChanges,
      message: context.l10n.youHaveUnsavedLayoutChangesLeave,
      confirmLabel: context.l10n.discard,
      destructive: true,
    );
  }

  Future<void> _save() async {
    try {
      await ref.read(floorEditorControllerProvider.notifier).save();
      if (mounted) context.showSnack(context.l10n.floorPlanSaved);
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _switchFloor(FloorArea floor) async {
    if (!await _confirmDiscard()) return;
    ref.read(selectedFloorIdProvider.notifier).select(floor.id);
    final elements = ref.read(floorElementsProvider).value ?? const [];
    ref.read(floorEditorControllerProvider.notifier).load(floor, elements);
  }

  Future<void> _addFloor() async {
    final access = ref.read(businessAccessProvider);
    final floors = ref.read(floorsProvider).value ?? const [];
    if (!access.canAddFloor(floors.length)) {
      if (mounted) {
        context.showSnack(
          context.l10n.thisRestaurantCanHaveAtMost2(context.l10n.floorsCount(access.maxFloors)),
          error: true,
        );
      }
      return;
    }
    final name = await showTextPrompt(
      context,
      title: context.l10n.newFloorArea,
      label: context.l10n.nameEGRooftop,
      confirmLabel: context.l10n.create,
      validator: (v) => v.trim().isEmpty ? context.l10n.requiredLabel : null,
    );
    if (name == null) return;
    try {
      final floor = await ref
          .read(floorRepositoryProvider)
          .createFloor(name: name, sortOrder: floors.length);
      if (!mounted) return;
      if (await _confirmDiscard()) {
        ref.read(selectedFloorIdProvider.notifier).select(floor.id);
        ref.read(floorEditorControllerProvider.notifier).load(floor, const []);
      }
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  Future<void> _floorMenu(FloorArea floor, String action) async {
    final repo = ref.read(floorRepositoryProvider);
    try {
      switch (action) {
        case 'rename':
          final name = await showTextPrompt(
            context,
            title: context.l10n.renameFloor,
            initialValue: floor.name,
            validator: (v) => v.trim().isEmpty ? context.l10n.requiredLabel : null,
          );
          if (name != null) await repo.updateFloor(floor.copyWith(name: name));
        case 'delete':
          final ok = await showConfirmDialog(
            context,
            title: context.l10n.delete3(floor.name),
            message:
                context.l10n.allTablesAndStructuresOnThis,
            confirmLabel: context.l10n.deleteFloor,
            destructive: true,
          );
          if (ok) {
            await repo.deleteFloor(floor.id);
            ref
                .read(floorEditorControllerProvider.notifier)
                .load(const FloorArea(id: '', name: ''), const []);
          }
        default:
          final preset = CanvasPreset.values.firstWhere(
            (p) => p.name == action,
          );
          final updated = floor.copyWith(
            width: preset.width,
            height: preset.height,
          );
          await repo.updateFloor(updated);
          final editor = ref.read(floorEditorControllerProvider);
          ref
              .read(floorEditorControllerProvider.notifier)
              .load(updated, editor.elements);
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _canvasKey.currentState?.fitToScreen(),
          );
      }
    } catch (e) {
      if (mounted) context.showError(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasRole = ref.watch(hasPermissionProvider(Permission.editFloorPlan));
    final access = ref.watch(businessAccessProvider);
    final canEdit = hasRole && access.canEditLayout;
    final floorsAsync = ref.watch(floorsProvider);
    final editor = ref.watch(floorEditorControllerProvider);
    final snap = ref.watch(snapToGridProvider);
    final controller = ref.read(floorEditorControllerProvider.notifier);

    ref.listen(activeFloorProvider, (prev, next) {
      if (prev?.id != next?.id || editor.floor == null) _syncFromRemote();
    });
    ref.listen(floorElementsProvider, (_, _) => _syncFromRemote());

    if (editor.floor == null || editor.floor!.id.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ref.read(activeFloorProvider) != null) _syncFromRemote();
      });
    }

    if (!canEdit) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.floorPlanEditor)),
        body: EmptyState(
          icon: Icons.lock_outline_rounded,
          title: context.l10n.restricted,
          message: hasRole
              ? context.l10n.floorPlanEditingHasBeenTurned
              : context.l10n.onlyOwnersAndManagersCanEdit2,
        ),
      );
    }

    final compact = context.isCompact;
    final floors = floorsAsync.value ?? const <FloorArea>[];
    final floor = editor.floor;
    final canAddFloor = access.canAddFloor(floors.length);

    return PopScope(
      canPop: !editor.dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmDiscard() && context.mounted) {
          ref
              .read(floorEditorControllerProvider.notifier)
              .load(
                editor.floor ?? const FloorArea(id: '', name: ''),
                ref.read(floorElementsProvider).value ?? const [],
              );
          if (context.mounted) context.go(AppRoutes.floor);
        }
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyS, control: true): _save,
          const SingleActivator(LogicalKeyboardKey.keyS, meta: true): _save,
          const SingleActivator(LogicalKeyboardKey.keyZ, control: true):
              _unlessTyping(controller.undo),
          const SingleActivator(LogicalKeyboardKey.keyZ, meta: true):
              _unlessTyping(controller.undo),
          const SingleActivator(LogicalKeyboardKey.keyD, control: true):
              _unlessTyping(controller.duplicateSelected),
        },
        child: Focus(
          autofocus: true,
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                tooltip: context.l10n.back,
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () async {
                  if (await _confirmDiscard() && context.mounted) {
                    _syncFromRemoteForced();
                    context.go(AppRoutes.floor);
                  }
                },
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.floorPlanEditor),
                  if (floor != null && floor.id.isNotEmpty)
                    Text(
                      [
                        context.l10n.tablesCount(editor.tableCount),
                        context.l10n.seatsCount(editor.seatCount),
                        if (editor.dirty) context.l10n.unsavedChanges,
                      ].join(' · '),
                      style: context.text.bodySmall?.copyWith(
                        color: editor.dirty
                            ? context.palette.warning
                            : context.palette.textMuted,
                      ),
                    ),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: context.l10n.undoCtrlZ,
                  onPressed: editor.canUndo ? controller.undo : null,
                  icon: const Icon(Icons.undo_rounded),
                ),
                IconButton(
                  tooltip: snap ? context.l10n.snapToGridOn : context.l10n.snapToGridOff,
                  isSelected: snap,
                  onPressed: () =>
                      ref.read(snapToGridProvider.notifier).toggle(),
                  icon: const Icon(Icons.grid_off_rounded),
                  selectedIcon: const Icon(Icons.grid_on_rounded),
                ),
                if (!compact) const SizedBox(width: AppSpacing.sm),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
                  child: LoadingButton(
                    label: context.l10n.save,
                    icon: Icons.cloud_upload_rounded,
                    loading: editor.saving,
                    onPressed: editor.dirty ? _save : null,
                  ),
                ),
              ],
            ),
            body: floorsAsync.isLoading && floors.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : floors.isEmpty
                ? EmptyState(
                    icon: Icons.layers_rounded,
                    title: context.l10n.createYourFirstFloor,
                    message: canAddFloor
                        ? context.l10n.aFloorIsADiningArea
                        : context.l10n.thePlatformAdminAllowsAtMost(access.maxFloors),
                    action: canAddFloor
                        ? FilledButton.icon(
                            onPressed: _addFloor,
                            icon: const Icon(Icons.add_rounded),
                            label: Text(context.l10n.addFloor),
                          )
                        : null,
                  )
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          AppSpacing.lg,
                          0,
                          AppSpacing.lg,
                          AppSpacing.sm,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: FloorTabs(
                                floors: floors,
                                selectedId: floor?.id,
                                onSelected: _switchFloor,
                                trailing: canAddFloor
                                    ? ActionChip(
                                        avatar: const Icon(
                                          Icons.add_rounded,
                                          size: 18,
                                        ),
                                        label: Text(context.l10n.addFloor),
                                        onPressed: _addFloor,
                                      )
                                    : null,
                              ),
                            ),
                            if (floor != null && floor.id.isNotEmpty)
                              PopupMenuButton<String>(
                                tooltip: context.l10n.floorOptions,
                                icon: const Icon(Icons.more_vert_rounded),
                                onSelected: (a) => _floorMenu(floor, a),
                                itemBuilder: (_) => [
                                  PopupMenuItem(
                                    value: 'rename',
                                    child: Text(context.l10n.renameFloor),
                                  ),
                                  const PopupMenuDivider(),
                                  for (final p in CanvasPreset.values)
                                    CheckedPopupMenuItem(
                                      value: p.name,
                                      checked:
                                          floor.width == p.width &&
                                          floor.height == p.height,
                                      child: Text(context.l10n.canvas(p.label)),
                                    ),
                                  const PopupMenuDivider(),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text(context.l10n.deleteFloor),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      const Divider(),
                      Expanded(
                        child: floor == null || floor.id.isEmpty
                            ? const Center(child: CircularProgressIndicator())
                            : _EditorBody(
                                canvasKey: _canvasKey,
                                transform: _transform,
                                floor: floor,
                                editor: editor,
                                snap: snap,
                              ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  /// Editor shortcuts must not fire while a text field has focus.
  VoidCallback _unlessTyping(VoidCallback action) => () {
    final focusContext = FocusManager.instance.primaryFocus?.context;
    final typing =
        focusContext?.findAncestorWidgetOfExactType<EditableText>() != null;
    if (!typing) action();
  };

  void _syncFromRemoteForced() {
    final floor = ref.read(activeFloorProvider);
    final elements = ref.read(floorElementsProvider).value;
    if (floor == null || elements == null) return;
    ref.read(floorEditorControllerProvider.notifier).load(floor, elements);
  }
}

class _EditorBody extends ConsumerWidget {
  const _EditorBody({
    required this.canvasKey,
    required this.transform,
    required this.floor,
    required this.editor,
    required this.snap,
  });

  final GlobalKey<FloorCanvasState> canvasKey;
  final TransformationController transform;
  final FloorArea floor;
  final FloorEditorState editor;
  final bool snap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(floorEditorControllerProvider.notifier);
    final compact = context.isCompact;
    final selected = editor.selected;

    final canvas = Stack(
      children: [
        Positioned.fill(
          child: FloorCanvas(
            key: canvasKey,
            floor: floor,
            elements: editor.elements,
            mode: FloorCanvasMode.edit,
            snapToGrid: snap,
            transformationController: transform,
            selectedIds: {?editor.selectedId},
            tableVisual: (t) =>
                TableVisual(selected: t.id == editor.selectedId),
            onElementTap: (e) => controller.select(e.id),
            onBackgroundTap: () => controller.select(null),
            onDragStart: (_) => controller.beginInteraction(),
            onDragUpdate: controller.move,
            onResize: controller.resize,
          ),
        ),
        PositionedDirectional(
          end: AppSpacing.lg,
          bottom: AppSpacing.lg,
          child: _ZoomControls(canvasKey: canvasKey),
        ),
        if (editor.elements.isEmpty)
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: context.colors.surface.withValues(alpha: 0.92),
                    borderRadius: AppRadius.lgAll,
                    border: Border.all(color: context.palette.border),
                  ),
                  child: Text(
                    compact
                        ? context.l10n.tapAddToPlaceTablesAnd
                        : context.l10n.pickATableOrStructureFrom,
                    style: context.text.bodyMedium,
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    if (compact) {
      return Column(
        children: [
          Expanded(child: canvas),
          Material(
            color: context.colors.surface,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => showModalBottomSheet<void>(
                          context: context,
                          isScrollControlled: true,
                          useSafeArea: true,
                          builder: (ctx) => SizedBox(
                            height: MediaQuery.sizeOf(ctx).height * 0.7,
                            child: ElementPalette(
                              onAdded: () => Navigator.of(ctx).pop(),
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(context.l10n.add),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: selected == null
                            ? null
                            : () => showModalBottomSheet<void>(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                builder: (ctx) => SizedBox(
                                  height: MediaQuery.sizeOf(ctx).height * 0.75,
                                  child: Consumer(
                                    builder: (ctx, ref, _) {
                                      final current = ref
                                          .watch(floorEditorControllerProvider)
                                          .selected;
                                      if (current == null) {
                                        WidgetsBinding.instance
                                            .addPostFrameCallback(
                                              (_) =>
                                                  Navigator.of(ctx).maybePop(),
                                            );
                                        return const SizedBox.shrink();
                                      }
                                      return ElementInspector(element: current);
                                    },
                                  ),
                                ),
                              ),
                        icon: const Icon(Icons.tune_rounded),
                        label: Text(
                          selected == null
                              ? context.l10n.selectItem
                              : context.l10n.edit2(selected.label),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        SizedBox(
          width: context.screenClass.isExpanded ? 280 : 236,
          child: Material(
            color: context.colors.surface,
            child: const ElementPalette(),
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(child: canvas),
        AnimatedSwitcher(
          duration: AppDurations.medium,
          transitionBuilder: (child, anim) => SizeTransition(
            sizeFactor: anim,
            axis: Axis.horizontal,
            child: child,
          ),
          child: selected == null
              ? const SizedBox.shrink(key: ValueKey('none'))
              : Row(
                  key: const ValueKey('inspector'),
                  children: [
                    const VerticalDivider(width: 1),
                    SizedBox(
                      width: 300,
                      child: Material(
                        color: context.colors.surface,
                        child: ElementInspector(element: selected),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ZoomControls extends StatelessWidget {
  const _ZoomControls({required this.canvasKey});

  final GlobalKey<FloorCanvasState> canvasKey;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: AppRadius.mdAll,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: context.l10n.zoomIn,
            onPressed: () => canvasKey.currentState?.zoomBy(1.25),
            icon: const Icon(Icons.add_rounded),
          ),
          IconButton(
            tooltip: context.l10n.zoomOut,
            onPressed: () => canvasKey.currentState?.zoomBy(0.8),
            icon: const Icon(Icons.remove_rounded),
          ),
          IconButton(
            tooltip: context.l10n.fitToScreen,
            onPressed: () => canvasKey.currentState?.fitToScreen(),
            icon: const Icon(Icons.fit_screen_rounded),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }
}
