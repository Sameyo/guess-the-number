import 'package:flutter/material.dart';

import '../engine.dart';
import 'theme.dart';
import 'widgets.dart';

/// Shown under the boards once a 2-player game is over and the players chose
/// "Review game": both secrets, a key for the digit marks, and the way out.
class ReviewPanel extends StatelessWidget {
  final String title;
  final List<(String, Code)> secrets;
  final bool marks;
  final ValueChanged<bool> onMarksChanged;
  final VoidCallback onHome;
  final VoidCallback onPlayAgain;

  const ReviewPanel({
    super.key,
    required this.title,
    required this.secrets,
    required this.marks,
    required this.onMarksChanged,
    required this.onHome,
    required this.onPlayAgain,
  });

  @override
  Widget build(BuildContext context) => Container(
    key: const Key('reviewPanel'),
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Palette.gridLineBold, width: 1.5),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Review · $title',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final (label, code) in secrets)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Palette.inkSoft,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final d in code.digits) DigitTile(d, size: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: marks
                  ? const Wrap(
                      spacing: 10,
                      children: [
                        _Legend(Palette.inPosition, 'right place'),
                        _Legend(Palette.identified, 'in number'),
                        _Legend(Palette.gridLineBold, 'faded: not in it'),
                      ],
                    )
                  : const Text(
                      'Mark each digit against the secret',
                      style: TextStyle(
                        fontSize: 12,
                        color: Palette.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
            Switch(
              key: const Key('reviewMarks'),
              value: marks,
              onChanged: onMarksChanged,
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                key: const Key('reviewHome'),
                onPressed: onHome,
                child: const Text('Home'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                key: const Key('reviewPlayAgain'),
                onPressed: onPlayAgain,
                child: const Text('Play again'),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend(this.color, this.label);

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 14,
        height: 3,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(width: 4),
      Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: Palette.inkSoft,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}
