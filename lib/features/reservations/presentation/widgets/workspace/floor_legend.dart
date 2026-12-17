import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/theme/app_tokens.dart';

/// One colour key of the floor legend.
class LegendEntry {
  const LegendEntry(this.color, this.label);

  final Color color;
  final String label;
}

/// Compact colour key floating over the floor canvas.
class FloorLegend extends StatelessWidget {
  const FloorLegend({super.key, required this.entries});

  final List<LegendEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.surface.withValues(alpha: 0.95),
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: context.palette.border),
      ),
      child: Wrap(
        spacing: 14,
        runSpacing: 6,
        children: [
          for (final e in entries)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: e.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(e.label, style: context.text.labelSmall),
              ],
            ),
        ],
      ),
    );
  }
}
