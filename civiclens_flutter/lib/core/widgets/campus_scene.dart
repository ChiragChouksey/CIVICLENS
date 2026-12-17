import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:my_fisrt_app_client/my_fisrt_app_client.dart'
    show ReportCategory, ReportStatus;
import '../theme/app_theme.dart';

/// One illustrative issue marker on the miniature campus.
///
/// Positions are normalized ground coordinates in the isometric scene
/// (-1..1 on each axis). These are sample illustrations, not real campus
/// data.
class CampusIssueMarker {
  const CampusIssueMarker({
    required this.id,
    required this.gx,
    required this.gy,
    required this.category,
    this.status = ReportStatus.open,
    this.label,
  });

  final String id;
  final double gx;
  final double gy;
  final ReportCategory category;
  final ReportStatus status;
  final String? label;
}

/// Default illustrative markers shown on the sample campus scene.
const sampleCampusIssues = <CampusIssueMarker>[
  CampusIssueMarker(
    id: 'streetlight',
    gx: 0.55,
    gy: -0.35,
    category: ReportCategory.utilities,
    label: 'Streetlight outage',
  ),
  CampusIssueMarker(
    id: 'leak',
    gx: -0.5,
    gy: 0.3,
    category: ReportCategory.infrastructure,
    label: 'Water leakage',
  ),
  CampusIssueMarker(
    id: 'path',
    gx: 0.1,
    gy: 0.55,
    category: ReportCategory.infrastructure,
    label: 'Damaged pathway',
  ),
  CampusIssueMarker(
    id: 'waste',
    gx: -0.2,
    gy: -0.55,
    category: ReportCategory.cleanliness,
    label: 'Overflowing bins',
  ),
  CampusIssueMarker(
    id: 'equipment',
    gx: 0.7,
    gy: 0.45,
    category: ReportCategory.facilities,
    status: ReportStatus.inProgress,
    label: 'Projector fault',
  ),
];

/// Projects normalized ground coordinates (gx, gy) plus a height z (0..1)
/// into scene-local coordinates for a canvas of [size].
Offset projectCampusPoint(
  double gx,
  double gy,
  double z,
  Size size,
) {
  final u = size.width * 0.16;
  final v = size.height * 0.085;
  return Offset(
    size.width / 2 + (gx - gy) * u,
    size.height * 0.52 + (gx + gy) * v - z * size.height * 0.42,
  );
}

/// An original miniature 3D college campus rendered in isometric projection:
/// academic buildings, pathways, green spaces, trees, streetlights, benches
/// and animated issue markers. Purely illustrative — it is not a real map.
class CampusScene extends StatefulWidget {
  const CampusScene({
    super.key,
    this.markers = sampleCampusIssues,
    this.height = 320,
    this.showLabels = false,
    this.onMarkerTap,
    this.hero = false,
  });

  final List<CampusIssueMarker> markers;
  final double height;
  final bool showLabels;
  final void Function(CampusIssueMarker marker)? onMarkerTap;
  final bool hero;

  @override
  State<CampusScene> createState() => _CampusSceneState();
}

class _CampusSceneState extends State<CampusScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.hero ? 24 : 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, widget.height);
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: size,
                painter: _CampusPainter(
                  t: _controller.value,
                  markers: widget.markers,
                  isDark: isDark,
                  hero: widget.hero,
                ),
                child: widget.onMarkerTap == null
                    ? null
                    : _MarkerTapLayer(
                        markers: widget.markers,
                        size: size,
                        onMarkerTap: widget.onMarkerTap!,
                      ),
              );
            },
          );
        },
      ),
    );
  }
}

class _MarkerTapLayer extends StatelessWidget {
  const _MarkerTapLayer({
    required this.markers,
    required this.size,
    required this.onMarkerTap,
  });

  final List<CampusIssueMarker> markers;
  final Size size;
  final void Function(CampusIssueMarker) onMarkerTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final marker in markers)
          Builder(
            builder: (_) {
              final pos = projectCampusPoint(marker.gx, marker.gy, 0.55, size);
              return Positioned(
                left: pos.dx - 22,
                top: pos.dy - 22,
                width: 44,
                height: 44,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onMarkerTap(marker),
                  child: const SizedBox.expand(),
                ),
              );
            },
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Scene description
// ---------------------------------------------------------------------------

class _Building {
  const _Building({
    required this.gx,
    required this.gy,
    required this.sx,
    required this.sy,
    required this.height,
    required this.tint,
  });

  final double gx, gy, sx, sy, height;
  final int tint; // 0 = white, 1 = silver, 2 = glass
}

const _buildings = <_Building>[
  _Building(gx: -0.55, gy: -0.45, sx: 0.34, sy: 0.3, height: 0.62, tint: 0),
  _Building(gx: 0.15, gy: -0.6, sx: 0.4, sy: 0.32, height: 0.8, tint: 2),
  _Building(gx: 0.65, gy: -0.15, sx: 0.3, sy: 0.28, height: 0.5, tint: 1),
  _Building(gx: -0.35, gy: 0.35, sx: 0.32, sy: 0.3, height: 0.45, tint: 1),
  _Building(gx: 0.35, gy: 0.5, sx: 0.36, sy: 0.3, height: 0.68, tint: 0),
];

const _trees = <({double gx, double gy, double s})>[
  (gx: -0.85, gy: 0.05, s: 1.0),
  (gx: -0.7, gy: -0.1, s: 0.8),
  (gx: 0.05, gy: -0.15, s: 0.9),
  (gx: 0.85, gy: 0.35, s: 1.1),
  (gx: -0.1, gy: 0.8, s: 0.85),
  (gx: 0.6, gy: 0.85, s: 0.75),
];

const _lamps = <({double gx, double gy})>[
  (gx: -0.2, gy: -0.3),
  (gx: 0.3, gy: 0.05),
  (gx: -0.45, gy: 0.55),
  (gx: 0.75, gy: -0.4),
];

const _benches = <({double gx, double gy})>[
  (gx: -0.05, gy: 0.28),
  (gx: 0.45, gy: -0.35),
];

class _CampusPainter extends CustomPainter {
  _CampusPainter({
    required this.t,
    required this.markers,
    required this.isDark,
    required this.hero,
  });

  final double t;
  final List<CampusIssueMarker> markers;
  final bool isDark;
  final bool hero;

  // Palette
  Color get ground =>
      isDark ? const Color(0xFF1B241E) : const Color(0xFFE4E9DF);
  Color get path => isDark ? const Color(0xFF2A333B) : const Color(0xFFD5DAE2);
  Color get green => isDark ? const Color(0xFF2C4433) : const Color(0xFFB7CDB4);
  Color get trunk => isDark ? const Color(0xFF3A322A) : const Color(0xFF8A7A66);
  Color get foliage =>
      isDark ? const Color(0xFF3E6B4C) : const Color(0xFF6E9A76);
  Color get foliageLight =>
      isDark ? const Color(0xFF4C7F5C) : const Color(0xFF8FB79A);
  Color get buildingWhite =>
      isDark ? const Color(0xFF2B3038) : const Color(0xFFF4F5F7);
  Color get buildingSilver =>
      isDark ? const Color(0xFF39404B) : const Color(0xFFDDE1E7);
  Color get buildingGlass =>
      isDark ? const Color(0xFF31435A) : const Color(0xFFB9CBDD);
  Color get window =>
      isDark ? const Color(0xFF10141B) : const Color(0xFF9FB0C3);
  Color get windowLit =>
      isDark ? const Color(0xFF7FB8E8) : const Color(0xFF6E93B8);

  @override
  void paint(Canvas canvas, Size size) {
    final breath = hero ? 1.0 + 0.012 * math.sin(t * 2 * math.pi) : 1.0;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(breath);
    canvas.translate(-size.width / 2, -size.height / 2);

    _drawGround(canvas, size);
    _drawPaths(canvas, size);
    _drawGreenSpaces(canvas, size);

    // Depth-sorted scene items.
    final items = <_SceneItem>[];
    for (final b in _buildings) {
      items.add(_SceneItem(depth: b.gx + b.gy, kind: _ItemKind.building, b: b));
    }
    for (final tr in _trees) {
      items.add(
        _SceneItem(depth: tr.gx + tr.gy + 0.01, kind: _ItemKind.tree, tree: tr),
      );
    }
    for (final l in _lamps) {
      items.add(_SceneItem(depth: l.gx + l.gy, kind: _ItemKind.lamp, lamp: l));
    }
    for (final bn in _benches) {
      items.add(
        _SceneItem(depth: bn.gx + bn.gy, kind: _ItemKind.bench, bench: bn),
      );
    }
    for (final m in markers) {
      items.add(
        _SceneItem(
          depth: m.gx + m.gy + 0.02,
          kind: _ItemKind.marker,
          marker: m,
        ),
      );
    }
    items.sort((a, b) => a.depth.compareTo(b.depth));

    _drawConnectionLines(canvas, size, items);

    for (final item in items) {
      switch (item.kind) {
        case _ItemKind.building:
          _drawBuilding(canvas, size, item.b!);
        case _ItemKind.tree:
          _drawTree(canvas, size, item.tree!.gx, item.tree!.gy, item.tree!.s);
        case _ItemKind.lamp:
          _drawLamp(canvas, size, item.lamp!.gx, item.lamp!.gy);
        case _ItemKind.bench:
          _drawBench(canvas, size, item.bench!.gx, item.bench!.gy);
        case _ItemKind.marker:
          _drawMarker(canvas, size, item.marker!);
      }
    }
    canvas.restore();
  }

  void _drawGround(Canvas canvas, Size size) {
    // Isometric ground diamond.
    final right = projectCampusPoint(1.35, -1.35, 0, size);
    final left = projectCampusPoint(-1.35, 1.35, 0, size);
    final top = projectCampusPoint(0, -1.9, 0, size);
    final bottom = projectCampusPoint(0, 1.9, 0, size);
    final path = Path()
      ..moveTo(right.dx, right.dy)
      ..lineTo(top.dx, top.dy)
      ..lineTo(left.dx, left.dy)
      ..lineTo(bottom.dx, bottom.dy)
      ..close();
    canvas.drawPath(path, Paint()..color = ground);
    // Subtle inner plaza.
    final inner = Path()
      ..moveTo(
        projectCampusPoint(0.5, -0.5, 0, size).dx,
        projectCampusPoint(0.5, -0.5, 0, size).dy,
      )
      ..lineTo(
        projectCampusPoint(0.9, -0.9, 0, size).dx,
        projectCampusPoint(0.9, -0.9, 0, size).dy,
      )
      ..lineTo(
        projectCampusPoint(-0.5, 0.5, 0, size).dx,
        projectCampusPoint(-0.5, 0.5, 0, size).dy,
      )
      ..lineTo(
        projectCampusPoint(-0.9, 0.9, 0, size).dx,
        projectCampusPoint(-0.9, 0.9, 0, size).dy,
      )
      ..close();
    canvas.drawPath(inner, Paint()..color = green.withValues(alpha: 0.5));
  }

  void _drawPaths(Canvas canvas, Size size) {
    // Two crossing walkways.
    final walkways = <(double, double, double, double)>[
      (-0.9, -0.9, 0.9, 0.9),
      (-0.9, 0.9, 0.9, -0.9),
    ];
    final paint = Paint()
      ..color = path
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.028
      ..strokeCap = StrokeCap.round;
    for (final (x1, y1, x2, y2) in walkways) {
      canvas.drawLine(
        projectCampusPoint(x1, y1, 0.001, size),
        projectCampusPoint(x2, y2, 0.001, size),
        paint,
      );
    }
  }

  void _drawGreenSpaces(Canvas canvas, Size size) {
    final paint = Paint()..color = green;
    for (final spot in const [
      (-0.8, -0.55),
      (0.05, 0.75),
      (-0.15, -0.85),
    ]) {
      final p = projectCampusPoint(spot.$1, spot.$2, 0, size);
      canvas.drawOval(
        Rect.fromCenter(
          center: p,
          width: size.width * 0.14,
          height: size.height * 0.05,
        ),
        paint,
      );
    }
  }

  void _drawConnectionLines(Canvas canvas, Size size, List<_SceneItem> items) {
    // Thin silver arcs linking issue markers — reads as a reporting network.
    final markerItems = items.where((i) => i.kind == _ItemKind.marker).toList();
    if (markerItems.length < 2) return;
    final paint = Paint()
      ..color = (isDark ? CivicColors.darkSilver : CivicColors.lightMetallic)
          .withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (var i = 0; i < markerItems.length - 1; i++) {
      final a = projectCampusPoint(
        markerItems[i].marker!.gx,
        markerItems[i].marker!.gy,
        0.3,
        size,
      );
      final b = projectCampusPoint(
        markerItems[i + 1].marker!.gx,
        markerItems[i + 1].marker!.gy,
        0.3,
        size,
      );
      final mid = Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2 - 14);
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..quadraticBezierTo(mid.dx, mid.dy, b.dx, b.dy);
      canvas.drawPath(path, paint);
    }
  }

  void _drawBuilding(Canvas canvas, Size size, _Building b) {
    final base = projectCampusPoint(b.gx, b.gy, 0, size);
    final w = size.width * b.sx;
    final d = size.width * b.sy * 0.5;
    final h = size.height * b.height;

    // Top face corners (iso diamond extruded upward).
    final top = projectCampusPoint(b.gx, b.gy, b.height, size);
    // Screen-space half extents approximating iso footprint.
    final hw = w / 2;
    final hd = d / 2;

    Color body;
    switch (b.tint) {
      case 1:
        body = buildingSilver;
      case 2:
        body = buildingGlass;
      default:
        body = buildingWhite;
    }

    // Left face
    final leftFace = Path()
      ..moveTo(base.dx - hw, base.dy)
      ..lineTo(base.dx, base.dy + hd)
      ..lineTo(top.dx, top.dy + hd)
      ..lineTo(top.dx - hw, top.dy)
      ..close();
    canvas.drawPath(leftFace, Paint()..color = _shade(body, -18));
    // Right face
    final rightFace = Path()
      ..moveTo(base.dx + hw, base.dy)
      ..lineTo(base.dx, base.dy + hd)
      ..lineTo(top.dx, top.dy + hd)
      ..lineTo(top.dx + hw, top.dy)
      ..close();
    canvas.drawPath(rightFace, Paint()..color = _shade(body, -34));
    // Top face
    final topFace = Path()
      ..moveTo(top.dx - hw, top.dy)
      ..lineTo(top.dx, top.dy - hd)
      ..lineTo(top.dx + hw, top.dy)
      ..lineTo(top.dx, top.dy + hd)
      ..close();
    canvas.drawPath(topFace, Paint()..color = body);

    // Windows on the two visible faces.
    final winPaint = Paint()..color = window;
    final litPaint = Paint()..color = windowLit;
    final rows = (b.height * 5).round().clamp(2, 5);
    for (var r = 0; r < rows; r++) {
      for (var cIdx = 0; cIdx < 3; cIdx++) {
        final fy = r / rows;
        final fx = (cIdx + 0.5) / 3 - 0.5;
        final lit = ((r * 3 + cIdx + b.tint) % 4) == 0;
        // Left face windows
        _drawWindow(
          canvas,
          leftFace,
          fx,
          fy,
          lit ? litPaint : winPaint,
          isLeft: true,
          hw: hw,
          hd: hd,
          h: h,
          base: base,
          top: top,
        );
        // Right face windows
        _drawWindow(
          canvas,
          rightFace,
          fx,
          fy,
          lit ? litPaint : winPaint,
          isLeft: false,
          hw: hw,
          hd: hd,
          h: h,
          base: base,
          top: top,
        );
      }
    }
    // Roof parapet line.
    canvas.drawPath(
      topFace,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = isDark ? CivicColors.darkBorder : CivicColors.lightBorder,
    );
  }

  void _drawWindow(
    Canvas canvas,
    Path face,
    double fx,
    double fy,
    Paint paint, {
    required bool isLeft,
    required double hw,
    required double hd,
    required double h,
    required Offset base,
    required Offset top,
  }) {
    // Approximate window position along the face using bilinear-ish lerp.
    // Left face corners: base(-hw,0) -> base(0,hd) -> top(0,hd) -> top(-hw,0)
    // Right face corners: base(hw,0) -> base(0,hd) -> top(0,hd) -> top(hw,0)
    Offset p00, p10, p01, p11;
    if (isLeft) {
      p00 = Offset(base.dx - hw, base.dy);
      p10 = Offset(base.dx, base.dy + hd);
      p01 = Offset(top.dx - hw, top.dy);
      p11 = Offset(top.dx, top.dy + hd);
    } else {
      p00 = Offset(base.dx + hw, base.dy);
      p10 = Offset(base.dx, base.dy + hd);
      p01 = Offset(top.dx + hw, top.dy);
      p11 = Offset(top.dx, top.dy + hd);
    }
    Offset bil(double u, double v) {
      final bottom = Offset.lerp(p00, p10, u)!;
      final t2 = Offset.lerp(p01, p11, u)!;
      return Offset.lerp(bottom, t2, v)!;
    }

    final u = fx + 0.5;
    final v = fy;
    final c = bil(u, v);
    // Window is a small quad aligned with the face.
    final du = bil(u + 0.08, v) - bil(u - 0.08, v);
    final dv = bil(u, v + 0.12) - bil(u, v - 0.02);
    final path = Path()
      ..moveTo(c.dx - du.dx / 2 - dv.dx / 2, c.dy - du.dy / 2 - dv.dy / 2)
      ..lineTo(c.dx + du.dx / 2 - dv.dx / 2, c.dy + du.dy / 2 - dv.dy / 2)
      ..lineTo(c.dx + du.dx / 2 + dv.dx / 2, c.dy + du.dy / 2 + dv.dy / 2)
      ..lineTo(c.dx - du.dx / 2 + dv.dx / 2, c.dy - du.dy / 2 + dv.dy / 2)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawTree(Canvas canvas, Size size, double gx, double gy, double s) {
    final base = projectCampusPoint(gx, gy, 0, size);
    final trunkH = size.height * 0.12 * s;
    final trunkPaint = Paint()..color = trunk;
    canvas.drawRect(
      Rect.fromLTWH(
        base.dx - size.width * 0.006 * s,
        base.dy - trunkH,
        size.width * 0.012 * s,
        trunkH,
      ),
      trunkPaint,
    );
    final crownCenter = Offset(
      base.dx,
      base.dy - trunkH - size.height * 0.05 * s,
    );
    final crownR = size.width * 0.05 * s;
    canvas.drawCircle(crownCenter, crownR * 1.15, Paint()..color = foliage);
    canvas.drawCircle(
      crownCenter.translate(-crownR * 0.4, -crownR * 0.3),
      crownR * 0.75,
      Paint()..color = foliageLight,
    );
  }

  void _drawLamp(Canvas canvas, Size size, double gx, double gy) {
    final base = projectCampusPoint(gx, gy, 0, size);
    final top = projectCampusPoint(gx, gy, 0.32, size);
    final polePaint = Paint()
      ..color = isDark ? CivicColors.darkSilver : CivicColors.lightMetallic
      ..strokeWidth = size.width * 0.008
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(base, top, polePaint);
    // Glowing head
    final glow = Paint()
      ..color = CivicColors.statusOpen.withValues(
        alpha: 0.25 + 0.1 * math.sin(t * 2 * math.pi),
      );
    canvas.drawCircle(top, size.width * 0.02, glow);
    canvas.drawCircle(
      top,
      size.width * 0.009,
      Paint()..color = isDark ? Colors.white70 : const Color(0xFFFFF3D6),
    );
  }

  void _drawBench(Canvas canvas, Size size, double gx, double gy) {
    final base = projectCampusPoint(gx, gy, 0, size);
    final paint = Paint()
      ..color = isDark ? const Color(0xFF4A4438) : const Color(0xFF9A8F7C);
    final w = size.width * 0.07;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: base.translate(0, -4), width: w, height: 7),
        const Radius.circular(3),
      ),
      paint,
    );
  }

  void _drawMarker(Canvas canvas, Size size, CampusIssueMarker m) {
    final pos = projectCampusPoint(
      m.gx,
      m.gy,
      0.55 + 0.03 * math.sin(t * 2 * math.pi + m.gx * 7),
      size,
    );
    final color = switch (m.status) {
      ReportStatus.open => CivicColors.statusOpen,
      ReportStatus.inProgress => CivicColors.statusInProgress,
      ReportStatus.resolved => CivicColors.statusResolved,
    };
    final r = size.width * 0.016;

    // Pulsing ground ring.
    final pulse = 0.5 + 0.5 * math.sin(t * 2 * math.pi + m.gy * 5);
    canvas.drawCircle(
      pos,
      r * (2.2 + pulse),
      Paint()..color = color.withValues(alpha: 0.18 + 0.12 * pulse),
    );

    // Floating pin.
    final pinPath = Path()
      ..moveTo(pos.dx, pos.dy - r * 2.6)
      ..cubicTo(
        pos.dx + r * 1.7,
        pos.dy - r * 1.4,
        pos.dx + r * 1.3,
        pos.dy + r * 0.6,
        pos.dx,
        pos.dy + r * 0.6,
      )
      ..cubicTo(
        pos.dx - r * 1.3,
        pos.dy + r * 0.6,
        pos.dx - r * 1.7,
        pos.dy - r * 1.4,
        pos.dx,
        pos.dy - r * 2.6,
      )
      ..close();
    canvas.drawPath(pinPath, Paint()..color = color);
    canvas.drawCircle(
      Offset(pos.dx, pos.dy - r * 1.1),
      r * 0.45,
      Paint()..color = Colors.white,
    );

    // Category glyph inside pin head area.
    _drawCategoryGlyph(
      canvas,
      pos.translate(0, -r * 1.35),
      r * 0.9,
      m.category,
      color,
    );

    // Label chip for hero scenes.
    if (hero && m.label != null) {
      _drawLabel(canvas, pos.translate(0, r * 1.4), m.label!, color, size);
    }
  }

  void _drawCategoryGlyph(
    Canvas canvas,
    Offset c,
    double r,
    ReportCategory category,
    Color color,
  ) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.28
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    switch (category) {
      case ReportCategory.utilities:
        // lightning bolt
        final p = Path()
          ..moveTo(c.dx + r * 0.2, c.dy - r)
          ..lineTo(c.dx - r * 0.4, c.dy + r * 0.15)
          ..lineTo(c.dx - r * 0.02, c.dy + r * 0.15)
          ..lineTo(c.dx - r * 0.2, c.dy + r)
          ..lineTo(c.dx + r * 0.4, c.dy - r * 0.2)
          ..lineTo(c.dx + r * 0.02, c.dy - r * 0.2)
          ..close();
        canvas.drawPath(p, Paint()..color = Colors.white);
      case ReportCategory.infrastructure:
        // cracked path / water drop
        canvas.drawPath(
          Path()
            ..moveTo(c.dx, c.dy - r)
            ..cubicTo(
              c.dx + r * 0.8,
              c.dy,
              c.dx + r * 0.5,
              c.dy + r * 0.9,
              c.dx,
              c.dy + r * 0.9,
            )
            ..cubicTo(
              c.dx - r * 0.5,
              c.dy + r * 0.9,
              c.dx - r * 0.8,
              c.dy,
              c.dx,
              c.dy - r,
            )
            ..close(),
          Paint()..color = Colors.white,
        );
      case ReportCategory.cleanliness:
        // leaf
        canvas.drawOval(
          Rect.fromCenter(center: c, width: r * 1.6, height: r * 0.9),
          Paint()..color = Colors.white,
        );
        canvas.drawLine(
          c.translate(-r * 0.6, 0),
          c.translate(r * 0.6, 0),
          Paint()
            ..color = color
            ..strokeWidth = r * 0.18,
        );
      case ReportCategory.facilities:
        // wrench-ish tool mark: exclamation in equipment
        canvas.drawLine(
          c.translate(0, -r * 0.7),
          c.translate(0, r * 0.2),
          paint,
        );
        canvas.drawCircle(c.translate(0, r * 0.6), r * 0.22, paint);
      case ReportCategory.safety:
        // warning triangle
        final tri = Path()
          ..moveTo(c.dx, c.dy - r * 0.8)
          ..lineTo(c.dx + r * 0.8, c.dy + r * 0.6)
          ..lineTo(c.dx - r * 0.8, c.dy + r * 0.6)
          ..close();
        canvas.drawPath(tri, paint);
        canvas.drawLine(
          c.translate(0, -r * 0.2),
          c.translate(0, r * 0.25),
          paint,
        );
        canvas.drawCircle(c.translate(0, r * 0.5), r * 0.12, paint);
      case ReportCategory.other:
        canvas.drawCircle(c, r * 0.55, paint);
    }
  }

  void _drawLabel(
    Canvas canvas,
    Offset pos,
    String text,
    Color color,
    Size size,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontSize: size.width * 0.022,
          fontWeight: FontWeight.w600,
          color: isDark ? CivicColors.darkText : CivicColors.lightText,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: pos,
        width: painter.width + 14,
        height: painter.height + 8,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(
      rect,
      Paint()..color = Colors.white.withValues(alpha: isDark ? 0.92 : 0.95),
    );
    canvas.drawRRect(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color.withValues(alpha: 0.6),
    );
    painter.paint(canvas, pos - Offset(painter.width / 2, painter.height / 2));
  }

  Color _shade(Color c, int amount) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness + amount / 1000).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  bool shouldRepaint(_CampusPainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.isDark != isDark ||
      oldDelegate.markers != markers ||
      oldDelegate.hero != hero;
}

enum _ItemKind { building, tree, lamp, bench, marker }

class _SceneItem {
  _SceneItem({
    required this.depth,
    required this.kind,
    this.b,
    this.tree,
    this.lamp,
    this.bench,
    this.marker,
  });

  final double depth;
  final _ItemKind kind;
  final _Building? b;
  final ({double gx, double gy, double s})? tree;
  final ({double gx, double gy})? lamp;
  final ({double gx, double gy})? bench;
  final CampusIssueMarker? marker;
}
