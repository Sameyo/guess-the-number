import 'package:flutter/material.dart';

import 'theme.dart';
import 'widgets.dart';

/// Opens the "How to read I and P" guide, with a worked example.
Future<void> showScoreGuide(BuildContext context, {int digitCount = 4}) =>
    showDialog<void>(
      context: context,
      builder: (context) => ScoreGuideDialog(digitCount: digitCount),
    );

/// Explains the I (identified) and P (in position) columns.
class ScoreGuideDialog extends StatelessWidget {
  final int digitCount;
  const ScoreGuideDialog({super.key, this.digitCount = 4});

  // Worked example: secret 1234, guess 1325 scores I3 P1.
  static const _secret = [1, 2, 3, 4];
  static const _guess = [1, 3, 2, 5];

  @override
  Widget build(BuildContext context) {
    const body = TextStyle(color: Palette.ink, fontSize: 15, height: 1.35);
    const small = TextStyle(color: Palette.inkSoft, fontSize: 13, height: 1.3);
    return AlertDialog(
      key: const Key('scoreGuideDialog'),
      backgroundColor: Palette.paper,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        'How to read I and P',
        style: TextStyle(fontWeight: FontWeight.w900, color: Palette.ink),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _Meaning(
              label: 'I',
              color: Palette.identified,
              title: 'Identified',
              text:
                  'How many of your digits are in the secret number, '
                  'in any spot.',
            ),
            const SizedBox(height: 10),
            const _Meaning(
              label: 'P',
              color: Palette.inPosition,
              title: 'In position',
              text:
                  'How many of those identified digits are also in the '
                  'right spot.',
            ),
            const SizedBox(height: 16),
            const Text(
              'Example',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Palette.ink,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 8),
            // One FittedBox for all three rows keeps the marks under the digits.
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _exampleRow('Secret', [
                    for (final d in _secret) DigitTile(d),
                  ]),
                  const SizedBox(height: 6),
                  _exampleRow('Guess', [
                    for (final d in _guess) DigitTile(d),
                    const SizedBox(width: 6),
                    const ScoreBadge(
                      label: 'I',
                      value: 3,
                      color: Palette.identified,
                    ),
                    const ScoreBadge(
                      label: 'P',
                      value: 1,
                      color: Palette.inPosition,
                    ),
                  ]),
                  const SizedBox(height: 4),
                  _exampleRow('', [
                    for (var i = 0; i < _guess.length; i++) _mark(i),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const _Bullet(
              color: Palette.inPosition,
              text: '1 is in the secret and in the right spot: counts for I and P.',
            ),
            const _Bullet(
              color: Palette.identified,
              text: '3 and 2 are in the secret but in other spots: I only.',
            ),
            const _Bullet(
              color: Palette.gridLineBold,
              text: "5 isn't in the secret: it doesn't count.",
            ),
            const SizedBox(height: 4),
            const Text('So the guess scores I 3, P 1.', style: body),
            const SizedBox(height: 12),
            Text(
              'P is part of I, so P is never bigger than I. You crack the '
              'number when P reaches $digitCount. The game never tells you '
              'which digits matched: that is the puzzle.',
              style: small,
            ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          key: const Key('scoreGuideClose'),
          style: FilledButton.styleFrom(backgroundColor: Palette.violet),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Got it'),
        ),
      ],
    );
  }

  static Widget _exampleRow(String label, List<Widget> children) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(
        width: 54,
        child: Text(
          label,
          style: const TextStyle(
            color: Palette.inkSoft,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
      ...children,
    ],
  );

  /// The tick, swap or cross under each digit of the example guess.
  static Widget _mark(int i) {
    final d = _guess[i];
    final (icon, color) = _secret[i] == d
        ? (Icons.check_circle, Palette.inPosition)
        : _secret.contains(d)
        ? (Icons.swap_horiz_rounded, Palette.identified)
        : (Icons.close_rounded, Palette.gridLineBold);
    // Matches DigitTile's footprint so the marks line up with the digits.
    return Container(
      width: 34,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      alignment: Alignment.center,
      child: Icon(icon, color: color, size: 22),
    );
  }
}

class _Meaning extends StatelessWidget {
  final String label;
  final Color color;
  final String title;
  final String text;
  const _Meaning({
    required this.label,
    required this.color,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 16,
          ),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$title: ',
                style: TextStyle(fontWeight: FontWeight.w900, color: color),
              ),
              TextSpan(text: text),
            ],
          ),
          style: const TextStyle(
            color: Palette.ink,
            fontSize: 15,
            height: 1.35,
          ),
        ),
      ),
    ],
  );
}

class _Bullet extends StatelessWidget {
  final Color color;
  final String text;
  const _Bullet({required this.color, required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Icon(Icons.circle, size: 9, color: color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Palette.ink,
              fontSize: 14,
              height: 1.3,
            ),
          ),
        ),
      ],
    ),
  );
}
