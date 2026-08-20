import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// The three time slots that sit above or below a playback progress bar.
///
/// Each slot takes an equal third so the center label stays centered whatever
/// its neighbours hold.
///
/// [chapterTitle] is rendered as a small pill above the center slot so the
/// chapter name stays visible while scrubbing without disturbing the time
/// slots.
class PlaybackTimeRow extends StatelessWidget {
  const PlaybackTimeRow({
    super.key,
    required this.left,
    required this.center,
    required this.right,
    this.bold = false,
    this.chapterTitle,
  });

  final String left;
  final String center;
  final String right;
  final bool bold;

  /// Chapter title shown centered above the row while it is non-empty.
  final String? chapterTitle;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: Colors.white70,
      fontSize: AppTypography.fontSizeXs,
      fontWeight: bold ? FontWeight.w600 : null,
    );
    Widget cell(String text, TextAlign align) => Expanded(
      child: Text(
        text,
        style: style,
        textAlign: align,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
    final row = Row(
      children: [
        cell(left, TextAlign.left),
        cell(center, TextAlign.center),
        cell(right, TextAlign.right),
      ],
    );
    final title = chapterTitle?.trim() ?? '';
    if (title.isEmpty) return row;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.spaceXs),
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: AppColorScheme.surfaceVariant.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(999),
              border: Border.fromBorderSide(
                const BorderSide(color: Colors.white24, width: 1),
              ),
            ),
            child: Text(
              title,
              // Same colour as the time slots so the title reads as part of
              // the same label group.
              style: TextStyle(
                color: Colors.white70,
                fontSize: AppTypography.fontSizeXs,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        row,
      ],
    );
  }
}
