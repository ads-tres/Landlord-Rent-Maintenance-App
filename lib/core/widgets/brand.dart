import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme.dart';
import '../utils/money.dart';

/// The Kiray mark: four windows, one still owing. The app icon is drawn from the same shape.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size.square(size), painter: const _MarkPainter()),
  );
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 34;
    void box(double x, double y, double side, double r, Color color) =>
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x * s, y * s, side * s, side * s),
            Radius.circular(r * s),
          ),
          Paint()..color = color,
        );
    box(0, 0, 34, 10, AppTheme.blue);
    box(7, 7, 8.5, 2.2, Colors.white);
    box(18.5, 7, 8.5, 2.2, Colors.white);
    box(7, 18.5, 8.5, 2.2, Colors.white);
    box(18.5, 18.5, 8.5, 2.2, const Color(0xFFFF8B4E));
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}

/// A big amount with a small currency in front. Shrinks rather than wraps.
class AmountText extends StatelessWidget {
  const AmountText(
    this.santim, {
    super.key,
    required this.locale,
    this.size = 38,
  });

  final int santim;
  final String locale;
  final double size;

  @override
  Widget build(BuildContext context) {
    final text = formatBirr(santim, locale: locale);
    final gap = text.indexOf(' ') + 1;
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: text.substring(0, gap),
              style: TextStyle(fontSize: size * .53, letterSpacing: 0),
            ),
            TextSpan(text: text.substring(gap)),
          ],
        ),
        maxLines: 1,
        style: TextStyle(
          color: AppTheme.ink,
          fontSize: size,
          height: 1.16,
          fontWeight: FontWeight.w600,
          letterSpacing: size * -.03,
        ),
      ),
    );
  }
}

/// How much of the month's rent is in: the amount, what was due, and a bar.
class CollectedHeader extends StatelessWidget {
  const CollectedHeader({
    super.key,
    this.label,
    required this.collected,
    required this.due,
    required this.locale,
  });

  final String? label;
  final int collected;
  final int due;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: AppTheme.slate);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label != null) ...[
          Text(label!, style: muted),
          const SizedBox(height: 4),
        ],
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 12,
          children: [
            AmountText(collected, locale: locale),
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                l10n.ofAmount(formatBirr(due, locale: locale)),
                style: muted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: ExcludeSemantics(
            child: LinearProgressIndicator(
              value: due > 0 ? (collected / due).clamp(0, 1).toDouble() : 0,
              minHeight: 8,
              color: AppTheme.blue,
              backgroundColor: AppTheme.track,
            ),
          ),
        ),
      ],
    );
  }
}
