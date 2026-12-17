import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';
import 'campus_companion.dart';

/// The CivicLens brand mark — an aperture/lens glyph in silver on slate.
class CivicLensMark extends StatelessWidget {
  const CivicLensMark({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5E7690), Color(0xFF2E3E50)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.12),
            blurRadius: size * 0.3,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _LensPainter(isDark: isDark),
      ),
    );
  }
}

class _LensPainter extends CustomPainter {
  _LensPainter({required this.isDark});
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width * 0.3;
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..color = Colors.white.withValues(alpha: 0.9);
    canvas.drawCircle(c, r, ring);
    canvas.drawCircle(
      c,
      r * 0.45,
      Paint()..color = const Color(0xFFBFE3FF).withValues(alpha: 0.9),
    );
    // Aperture blades hint.
    final blade = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.045
      ..color = Colors.white.withValues(alpha: 0.55);
    for (var i = 0; i < 6; i++) {
      final a = i * math.pi / 3;
      canvas.drawLine(
        c + Offset(math.cos(a), math.sin(a)) * r * 0.45,
        c + Offset(math.cos(a + 0.6), math.sin(a + 0.6)) * r,
        blade,
      );
    }
  }

  @override
  bool shouldRepaint(_LensPainter oldDelegate) => oldDelegate.isDark != isDark;
}

/// Logo + wordmark used across site and app.
class CivicLensLogo extends StatelessWidget {
  const CivicLensLogo({
    super.key,
    this.size = 34,
    this.showWordmark = true,
    this.onTap,
  });

  final double size;
  final bool showWordmark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? CivicColors.darkText : CivicColors.lightText;
    final widget = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CivicLensMark(size: size),
        if (showWordmark) ...[
          SizedBox(width: size * 0.28),
          Text(
            'CivicLens',
            style: GoogleFonts.sora(
              fontSize: size * 0.62,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ],
    );
    if (onTap == null) return widget;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: widget,
    );
  }
}

/// A premium surface card used across the product.
class CivicCard extends StatelessWidget {
  const CivicCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.onTap,
    this.gradient,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark ? CivicColors.darkCard : CivicColors.lightSurface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? CivicColors.darkBorder : CivicColors.lightBorder,
            ),
            gradient: gradient,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Animates its child in with a fade + slide when it scrolls into view
/// (web-friendly reveal; on mobile it animates on first build).
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({super.key, required this.child, this.delay = 0});

  final Widget child;
  final int delay;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Empty state with the Campus Companion mascot.
class CivicEmptyState extends StatelessWidget {
  const CivicEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.action,
    this.pose = MascotPose.empty,
  });

  final String title;
  final String message;
  final Widget? action;
  final MascotPose pose;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CampusCompanion(pose: pose, size: 110),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: 20),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Inline error state with retry.
class CivicErrorView extends StatelessWidget {
  const CivicErrorView({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
