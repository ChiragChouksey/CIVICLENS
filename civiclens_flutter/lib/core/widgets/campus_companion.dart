import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Poses for the CivicLens Campus Companion mascot.
enum MascotPose {
  idle,
  welcome,
  reporting,
  processing,
  success,
  empty,
  help,
}

/// The CivicLens Campus Companion — an original mascot: a small, friendly
/// campus-assistant character with a white/silver body, an illuminated visor
/// face, an antenna beacon and a report-marker emblem. Drawn entirely with
/// canvas so it stays crisp at any size.
class CampusCompanion extends StatefulWidget {
  const CampusCompanion({
    super.key,
    this.pose = MascotPose.idle,
    this.size = 120,
    this.animate = true,
  });

  final MascotPose pose;
  final double size;
  final bool animate;

  @override
  State<CampusCompanion> createState() => _CampusCompanionState();
}

class _CampusCompanionState extends State<CampusCompanion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    if (widget.animate) _controller.repeat();
  }

  @override
  void didUpdateWidget(CampusCompanion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value * 2 * math.pi;
        // Gentle float + a slow processing spin for the processing pose.
        final floatY = math.sin(t) * 4;
        final spin = widget.pose == MascotPose.processing
            ? math.sin(t * 2) * 0.12
            : math.sin(t) * 0.02;
        // Blink: eyes close briefly twice per cycle.
        final blinkPhase = (_controller.value * 2) % 1.0;
        final eyeOpen = blinkPhase > 0.94 || blinkPhase < 0.04 ? 0.15 : 1.0;
        return Transform.translate(
          offset: Offset(0, floatY),
          child: Transform.rotate(
            angle: spin,
            child: CustomPaint(
              size: Size.square(widget.size),
              painter: _CompanionPainter(
                pose: widget.pose,
                isDark: isDark,
                eyeOpen: eyeOpen,
                t: _controller.value,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CompanionPainter extends CustomPainter {
  _CompanionPainter({
    required this.pose,
    required this.isDark,
    required this.eyeOpen,
    required this.t,
  });

  final MascotPose pose;
  final bool isDark;
  final double eyeOpen;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    // Soft ground shadow.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, h * 0.9),
        width: w * 0.52,
        height: h * 0.07,
      ),
      Paint()..color = Colors.black.withValues(alpha: isDark ? 0.35 : 0.12),
    );

    // Body — rounded capsule with silver gradient.
    final bodyRect = Rect.fromCenter(
      center: Offset(cx, h * 0.58),
      width: w * 0.6,
      height: h * 0.52,
    );
    final bodyRRect = RRect.fromRectAndRadius(
      bodyRect,
      Radius.circular(w * 0.3),
    );
    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? const [Color(0xFF3A4048), Color(0xFF23272E)]
            : const [Color(0xFFFFFFFF), Color(0xFFDDE1E7)],
      ).createShader(bodyRect);
    canvas.drawRRect(bodyRRect, bodyPaint);
    canvas.drawRRect(
      bodyRRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = isDark ? CivicColors.darkBorder : CivicColors.lightBorder,
    );

    // Chest emblem — a small campus location marker.
    _drawLocationMark(
      canvas,
      Offset(cx, h * 0.66),
      w * 0.11,
      isDark ? CivicColors.campusGreenLight : CivicColors.campusGreen,
    );

    // Visor face band.
    final visorRect = Rect.fromCenter(
      center: Offset(cx, h * 0.4),
      width: w * 0.46,
      height: h * 0.22,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(visorRect, Radius.circular(h * 0.08)),
      Paint()
        ..color = isDark ? const Color(0xFF0C0E12) : const Color(0xFF14171D),
    );

    // Eyes inside the visor.
    final eyeY = visorRect.center.dy;
    final eyeDX = w * 0.1;
    final eyeR = w * 0.045 * eyeOpen;
    final eyePaint = Paint()..color = const Color(0xFFBFE3FF);
    final glowPaint = Paint()
      ..color = const Color(
        0xFF7FB8E8,
      ).withValues(alpha: 0.35 + 0.2 * math.sin(t * 2 * math.pi));
    for (final dx in [-eyeDX, eyeDX]) {
      canvas.drawCircle(Offset(cx + dx, eyeY), eyeR * 1.8, glowPaint);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx + dx, eyeY),
          width: eyeR * 2,
          height: eyeR * 2.2 * eyeOpen.clamp(0.1, 1.0),
        ),
        eyePaint,
      );
    }

    // Mouth — varies by pose.
    final mouthPaint = Paint()
      ..color = const Color(0xFFBFE3FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.012
      ..strokeCap = StrokeCap.round;
    final mouthY = visorRect.bottom - h * 0.045;
    final mouthPath = Path();
    switch (pose) {
      case MascotPose.success:
        mouthPath.moveTo(cx - w * 0.06, mouthY);
        mouthPath.quadraticBezierTo(
          cx,
          mouthY + h * 0.05,
          cx + w * 0.06,
          mouthY,
        );
      case MascotPose.processing:
        // small "o" of concentration
        canvas.drawCircle(
          Offset(cx, mouthY),
          w * 0.025,
          mouthPaint..style = PaintingStyle.stroke,
        );
      case MascotPose.help:
        mouthPath.moveTo(cx - w * 0.05, mouthY);
        mouthPath.lineTo(cx + w * 0.05, mouthY);
      default:
        mouthPath.moveTo(cx - w * 0.055, mouthY);
        mouthPath.quadraticBezierTo(
          cx,
          mouthY + h * 0.025,
          cx + w * 0.055,
          mouthY,
        );
    }
    if (pose != MascotPose.processing) {
      canvas.drawPath(mouthPath, mouthPaint);
    }

    // Antenna with glowing beacon.
    final antennaTop = Offset(cx, h * 0.12);
    canvas.drawLine(
      Offset(cx, h * 0.28),
      antennaTop,
      Paint()
        ..color = isDark ? CivicColors.darkSilver : CivicColors.lightMetallic
        ..strokeWidth = w * 0.014
        ..strokeCap = StrokeCap.round,
    );
    final beaconR = w * 0.045 * (1 + 0.15 * math.sin(t * 2 * math.pi));
    canvas.drawCircle(
      antennaTop,
      beaconR * 2.2,
      Paint()..color = CivicColors.campusGreen.withValues(alpha: 0.25),
    );
    canvas.drawCircle(
      antennaTop,
      beaconR,
      Paint()..color = CivicColors.campusGreen,
    );

    // Little arms.
    final armPaint = Paint()
      ..color = isDark ? const Color(0xFF2B3038) : const Color(0xFFC9CED6)
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    final armY = h * 0.62;
    canvas.drawLine(
      Offset(cx - w * 0.3, armY),
      Offset(cx - w * 0.4, armY + h * 0.06),
      armPaint,
    );
    canvas.drawLine(
      Offset(cx + w * 0.3, armY),
      Offset(cx + w * 0.4, armY + h * 0.06),
      armPaint,
    );

    // Success pose: little celebratory sparkles.
    if (pose == MascotPose.success) {
      final sparklePaint = Paint()..color = CivicColors.statusResolved;
      for (var i = 0; i < 3; i++) {
        final sx = cx + (i - 1) * w * 0.28;
        final sy = h * 0.18 + math.sin(t * 2 * math.pi + i) * 3;
        canvas.drawCircle(Offset(sx, sy), w * 0.02, sparklePaint);
      }
    }
  }

  void _drawLocationMark(Canvas canvas, Offset center, double r, Color color) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(center.dx, center.dy - r)
      ..cubicTo(
        center.dx + r * 0.9,
        center.dy - r * 0.4,
        center.dx + r * 0.7,
        center.dy + r,
        center.dx,
        center.dy + r,
      )
      ..cubicTo(
        center.dx - r * 0.7,
        center.dy + r,
        center.dx - r * 0.9,
        center.dy - r * 0.4,
        center.dx,
        center.dy - r,
      )
      ..close();
    canvas.drawPath(path, paint);
    canvas.drawCircle(
      center.translate(0, -r * 0.35),
      r * 0.28,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_CompanionPainter oldDelegate) =>
      oldDelegate.pose != pose ||
      oldDelegate.isDark != isDark ||
      oldDelegate.eyeOpen != eyeOpen ||
      oldDelegate.t != t;
}
