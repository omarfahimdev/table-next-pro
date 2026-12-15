import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../domain/entities/floor_area.dart';
import '../controllers/floor_providers.dart';
import '../../../../core/l10n/app_l10n.dart';

/// Horizontal list of floor chips.
class FloorTabs extends ConsumerWidget {
  const FloorTabs({
    super.key,
    required this.floors,
    required this.selectedId,
    this.onSelected,
    this.trailing,
  });

  final List<FloorArea> floors;
  final String? selectedId;
  final ValueChanged<FloorArea>? onSelected;
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final f in floors)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
              child: ChoiceChip(
                avatar: Icon(
                  Icons.layers_rounded,
                  size: 16,
                  color: f.id == selectedId ? context.colors.primary : context.palette.textMuted,
                ),
                label: Text(f.name),
                selected: f.id == selectedId,
                showCheckmark: false,
                onSelected: (_) {
                  if (onSelected != null) {
                    onSelected!(f);
                  } else {
                    ref.read(selectedFloorIdProvider.notifier).select(f.id);
                  }
                },
              ),
            ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Canvas size presets for a floor.
enum CanvasPreset {
  small(1200, 800),
  medium(1600, 1000),
  large(2200, 1400),
  xl(3000, 1800);
  String get label => switch (this) {
    CanvasPreset.small => appL10n.small,
    CanvasPreset.medium => appL10n.medium,
    CanvasPreset.large => appL10n.large,
    CanvasPreset.xl => appL10n.extraLarge,
  };


  const CanvasPreset(this.width, this.height);
  final double width;
  final double height;
}
