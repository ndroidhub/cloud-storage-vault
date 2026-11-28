import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/vault_theme.dart';

/// Signature Neo-Brutalist Swiss Slashed/Hatched Radial Progress Ring.
/// Renders diagonal hatch ticks along the track and a high-contrast active arc.
class SlashedRadialRingPainter extends CustomPainter {
  const SlashedRadialRingPainter({
    required this.progress,
    required this.isDark,
    this.activeColor = VaultColors.electricLemon,
    this.strokeWidth = 18,
  });

  final double progress;
  final bool isDark;
  final Color activeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Base track
    final trackPaint = Paint()
      ..color = isDark ? const Color(0xFF262626) : const Color(0xFFEAEAEA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;
    canvas.drawCircle(center, radius, trackPaint);

    // Slashed hatch marks around the entire ring track
    final slashPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.14)
          : VaultColors.obsidian.withValues(alpha: 0.16)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    const int tickCount = 48;
    for (int i = 0; i < tickCount; i++) {
      final angle = (2 * math.pi * i) / tickCount - math.pi / 2;
      final inner = Offset(
        center.dx + (radius - strokeWidth * 0.42) * math.cos(angle - 0.03),
        center.dy + (radius - strokeWidth * 0.42) * math.sin(angle - 0.03),
      );
      final outer = Offset(
        center.dx + (radius + strokeWidth * 0.42) * math.cos(angle + 0.03),
        center.dy + (radius + strokeWidth * 0.42) * math.sin(angle + 0.03),
      );
      canvas.drawLine(inner, outer, slashPaint);
    }

    // Active progress arc
    final clamped = progress.clamp(0.0, 1.0);
    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * clamped;
    canvas.drawArc(rect, startAngle, sweepAngle, false, activePaint);

    // Crisp Swiss outline ring
    final borderPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.12)
          : VaultColors.obsidian.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawCircle(center, radius + strokeWidth / 2, borderPaint);
    canvas.drawCircle(center, radius - strokeWidth / 2, borderPaint);
  }

  @override
  bool shouldRepaint(covariant SlashedRadialRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark ||
        oldDelegate.activeColor != activeColor;
  }
}

/// Signature Radial Voice Waveform Visualizer for Voice Lock Auth & Enrollment.
class VoiceWaveformPainter extends CustomPainter {
  const VoiceWaveformPainter({
    required this.isDark,
    this.phase = 0.35,
    this.isActive = true,
  });

  final bool isDark;
  final double phase;
  final bool isActive;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.min(size.width, size.height) / 2;
    final innerRadius = maxRadius * 0.44;

    // Outer concentric guide circles
    final guidePaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.08)
          : VaultColors.obsidian.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawCircle(center, maxRadius * 0.94, guidePaint);
    canvas.drawCircle(center, maxRadius * 0.72, guidePaint);

    // Radial frequency bars
    const int barCount = 56;
    for (int i = 0; i < barCount; i++) {
      final angle = (2 * math.pi * i) / barCount - math.pi / 2;
      final wave = isActive
          ? (0.35 +
              0.65 *
                  (0.5 +
                      0.5 *
                          math.sin(i * 0.45 + phase * math.pi * 2) *
                          math.cos(i * 0.2 - phase * math.pi)))
          : 0.25;
      final barLen = (maxRadius - innerRadius) * 0.78 * wave;
      final start = Offset(
        center.dx + innerRadius * math.cos(angle),
        center.dy + innerRadius * math.sin(angle),
      );
      final end = Offset(
        center.dx + (innerRadius + barLen) * math.cos(angle),
        center.dy + (innerRadius + barLen) * math.sin(angle),
      );

      final isHighlight = i % 3 == 0 || wave > 0.65;
      final barPaint = Paint()
        ..color = isHighlight
            ? VaultColors.electricLemon
            : (isDark ? Colors.white54 : VaultColors.obsidian)
        ..strokeWidth = isHighlight ? 3.2 : 2.0
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(start, end, barPaint);
    }

    // Center tactile circle
    final corePaint = Paint()
      ..color = VaultColors.electricLemon
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, innerRadius * 0.82, corePaint);

    final coreBorder = Paint()
      ..color = VaultColors.obsidian
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(center, innerRadius * 0.82, coreBorder);
  }

  @override
  bool shouldRepaint(covariant VoiceWaveformPainter oldDelegate) {
    return oldDelegate.phase != phase ||
        oldDelegate.isDark != isDark ||
        oldDelegate.isActive != isActive;
  }
}
