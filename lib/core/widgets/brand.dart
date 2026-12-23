import 'package:flutter/material.dart';

import '../theme.dart';

/// The Kiray mark: a roof over a woven diamond. The app icon is drawn from the same shape.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 32});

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
    final s = size.width;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(s * .27)),
      Paint()..color = AppTheme.forest,
    );
    canvas.drawPath(
      Path()
        ..moveTo(s * .24, s * .46)
        ..lineTo(s * .5, s * .24)
        ..lineTo(s * .76, s * .46),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * .085
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      diamond(Offset(s * .5, s * .62), s * .155),
      Paint()..color = AppTheme.gold,
    );
    canvas.drawPath(
      diamond(Offset(s * .5, s * .62), s * .06),
      Paint()..color = AppTheme.forest,
    );
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}

Path diamond(Offset c, double r) => Path()
  ..moveTo(c.dx, c.dy - r)
  ..lineTo(c.dx + r, c.dy)
  ..lineTo(c.dx, c.dy + r)
  ..lineTo(c.dx - r, c.dy)
  ..close();

/// The deep green card for the most important amount on a screen, finished with a
/// tibeb: the woven border of Ethiopian cotton dress.
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0E5A41), AppTheme.forest],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: DefaultTextStyle.merge(
              style: const TextStyle(color: Colors.white),
              child: child,
            ),
          ),
          const Tibeb(),
        ],
      ),
    );
  }
}

/// A thin band of woven diamonds.
class Tibeb extends StatelessWidget {
  const Tibeb({super.key, this.height = 18});

  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size(double.infinity, height),
      painter: const _TibebPainter(),
    ),
  );
}

class _TibebPainter extends CustomPainter {
  const _TibebPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final thread = Paint()
      ..color = AppTheme.gold.withValues(alpha: .55)
      ..strokeWidth = 1;
    final outline = Paint()
      ..color = AppTheme.gold.withValues(alpha: .8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    final fill = Paint()..color = AppTheme.gold;

    canvas.drawLine(const Offset(0, .5), Offset(size.width, .5), thread);

    // A whole number of diamonds, so none is cut at the edges.
    final count = (size.width / h).floor().clamp(1, 1000);
    final step = size.width / count;
    for (var i = 0; i < count; i++) {
      final c = Offset(step * (i + .5), h / 2 + .5);
      canvas.drawPath(diamond(c, h * .3), outline);
      canvas.drawPath(diamond(c, h * .11), fill);
      if (i > 0) {
        canvas.drawPath(diamond(Offset(step * i, c.dy), h * .08), fill);
      }
    }
  }

  @override
  bool shouldRepaint(_TibebPainter oldDelegate) => false;
}
