import 'dart:math';

import 'package:flutter/material.dart';

/// The two pictures used for properties and at the top of pages.
enum Scene {
  /// A block of flats on a blue sky.
  building,

  /// A row of houses, for a compound with only a few units.
  houses;

  static Scene forUnits(int count) => count > 5 ? building : houses;
}

/// Draws a [Scene] to fill the space it is given, anchored to the ground.
/// Drawn in code, so it stays sharp and adds nothing to the download.
class ScenePicture extends StatelessWidget {
  const ScenePicture(this.scene, {super.key, this.sky = 0});

  final Scene scene;

  /// Empty sky to leave at the top, for a title over the picture.
  final double sky;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: ClipRect(
        child: CustomPaint(
          size: Size.infinite,
          painter: _ScenePainter(scene, sky),
        ),
      ),
    ),
  );
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter(this.scene, this.sky);

  final Scene scene;
  final double sky;

  static const _blue = Color(0xFF1B45C4);
  static const _navy = Color(0xFF12338F);
  static const _pane = Color(0xFF5C8DFF);
  static const _paneOrange = Color(0xFFFF8B4E);
  static const _paneEmpty = Color(0xFFE6EAF4);
  static const _sill = Color(0xFFC9D5F0);
  static const _roof = Color(0xFFE8733C);
  static const _rust = Color(0xFFB94F1E);
  static const _grass = Color(0xFFBFE6D1);

  @override
  void paint(Canvas canvas, Size size) {
    // The picture is 390 × 260: cover the space, centred, standing on the bottom edge.
    final scale = max(size.width / 390, (size.height - sky) / 260);
    canvas
      ..translate((size.width - 390 * scale) / 2, size.height - 260 * scale)
      ..scale(scale);
    final d = _Draw(canvas);
    switch (scene) {
      case Scene.building:
        _building(d);
      case Scene.houses:
        _houses(d);
    }
  }

  void _building(_Draw d) {
    d.rect(-2000, -2000, 4400, 2300, const Color(0xFFD3E4FF));
    d.circle(300, 66, 24, const Color(0xFFFFE9B8));
    _cloud(d, 66, 74, 1, Colors.white);
    _cloud(d, 318, 112, .7, Colors.white);
    const far = Color(0xFFBDD4FB);
    for (final (x, y, w) in const [
      (-46.0, 168.0, 54.0),
      (8.0, 150.0, 42.0),
      (50.0, 126.0, 34.0),
      (306.0, 142.0, 38.0),
      (344.0, 164.0, 46.0),
      (390.0, 148.0, 40.0),
    ]) {
      d.rect(x, y, w, 90, far);
    }
    _ground(d);
    d.poly(const [
      (171, 228),
      (195, 228),
      (211, 260),
      (155, 260),
    ], const Color(0xFFEEF7F2));
    _tree(d, 98, 232, 1);

    // The block: its side, its front, then the flat roof.
    d.poly(const [
      (241, 50),
      (269, 63),
      (269, 228),
      (241, 228),
    ], const Color(0xFFDCE4F6));
    d.rect(125, 50, 116, 178, Colors.white);
    d.poly(const [(245, 42), (275, 56), (275, 65), (245, 52)], _navy);
    d.rect(119, 42, 126, 10, _blue, 1.5);
    const panes = [
      [_pane, _paneEmpty, _pane],
      [_pane, _paneOrange, _pane],
      [_pane, _pane, _pane],
      [_pane, _pane, _paneOrange],
    ];
    for (final (row, colors) in panes.indexed) {
      final y = 64.0 + row * 34;
      for (final (column, color) in colors.indexed) {
        _window(d, 137.0 + column * 34, y, 24, 21, color);
      }
      d.poly([
        (250, y + 6),
        (262, y + 11),
        (262, y + 29),
        (250, y + 25),
      ], const Color(0xFFB4C4EA));
    }
    d.rect(125, 199, 116, 29, const Color(0xFFEDF1FA));
    d.poly(const [(165, 200), (201, 200), (205, 206), (161, 206)], _paneOrange);
    d.rect(171, 206, 24, 22, _blue);
    d.circle(190, 218, 1.5, Colors.white);
    _tree(d, 296, 234, 1.15);
    _tree(d, 44, 240, .8, light: true);
  }

  void _houses(_Draw d) {
    d.rect(-2000, -2000, 4400, 2300, const Color(0xFFFFE1D0));
    d.circle(112, 62, 24, const Color(0xFFFFF7EC));
    _cloud(d, 222, 70, 1, const Color(0xFFFFF7F1));
    d.path(
      Path()
        ..moveTo(-60, 214)
        ..cubicTo(0, 194, 90, 144, 190, 180)
        ..cubicTo(290, 216, 360, 194, 450, 154)
        ..lineTo(450, 260)
        ..lineTo(-60, 260)
        ..close(),
      const Color(0xFFFFCDB2),
    );
    _ground(d);
    _tree(d, 58, 236, 1);
    for (final (i, (wall, roof, dark, pane)) in const [
      (Colors.white, _blue, _navy, _pane),
      (Color(0xFFD3E4FF), _roof, _rust, _pane),
      (Colors.white, _blue, _navy, _pane),
      (Color(0xFFFFEBC2), _roof, _rust, _paneOrange),
    ].indexed) {
      final x = 81.0 + i * 58;
      d.rect(x + 38, 104, 8, 24, dark);
      d.rect(x, 138, 54, 90, wall);
      d.poly([(x - 5, 141), (x + 27, 100), (x + 59, 141)], roof);
      _window(d, x + 15, 152, 24, 22, pane);
      d.path(
        Path()..addRRect(
          RRect.fromLTRBAndCorners(
            x + 19,
            190,
            x + 35,
            228,
            topLeft: const Radius.circular(8),
            topRight: const Radius.circular(8),
          ),
        ),
        dark,
      );
    }
    d.rect(70, 228, 250, 4, const Color(0xFFA5D8BC), 2);
    _tree(d, 338, 238, 1.05);
  }

  void _ground(_Draw d) => d.path(
    Path()
      ..moveTo(-60, 232)
      ..cubicTo(30, 210, 130, 210, 210, 217)
      ..cubicTo(290, 224, 360, 224, 450, 211)
      ..lineTo(450, 262)
      ..lineTo(-60, 262)
      ..close(),
    _grass,
  );

  void _window(_Draw d, double x, double y, double w, double h, Color color) {
    d.rect(x, y, w, h, color, 2);
    d.rect(x - 2, y + h, w + 4, 3, _sill, 1);
  }

  void _cloud(_Draw d, double x, double y, double s, Color color) {
    d.rect(x, y, 72 * s, 18 * s, color, 9 * s);
    d.circle(x + 26 * s, y, 14 * s, color);
    d.circle(x + 46 * s, y + 3 * s, 10 * s, color);
  }

  void _tree(_Draw d, double x, double y, double s, {bool light = false}) {
    final leaf = light ? const Color(0xFF5FB692) : const Color(0xFF4FA883);
    final shine = light ? const Color(0xFF86D0AE) : const Color(0xFF74C5A0);
    d.rect(x - 3 * s, y - 36 * s, 6 * s, 36 * s, const Color(0xFF8C6A55), 2);
    d.circle(x, y - 54 * s, 21 * s, leaf);
    d.circle(x - 13 * s, y - 40 * s, 14 * s, leaf);
    d.circle(x + 14 * s, y - 41 * s, 14 * s, leaf);
    d.circle(x - 6 * s, y - 60 * s, 9 * s, shine);
  }

  @override
  bool shouldRepaint(_ScenePainter old) => old.scene != scene || old.sky != sky;
}

class _Draw {
  _Draw(this._canvas);

  final Canvas _canvas;

  void rect(
    double x,
    double y,
    double w,
    double h,
    Color color, [
    double radius = 0,
  ]) => _canvas.drawRRect(
    RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(radius)),
    Paint()..color = color,
  );

  void circle(double x, double y, double r, Color color) =>
      _canvas.drawCircle(Offset(x, y), r, Paint()..color = color);

  void poly(List<(double, double)> points, Color color) => path(
    Path()..addPolygon([for (final (x, y) in points) Offset(x, y)], true),
    color,
  );

  void path(Path p, Color color) => _canvas.drawPath(p, Paint()..color = color);
}
