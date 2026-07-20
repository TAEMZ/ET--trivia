import 'package:flutter/material.dart';
import 'colors.dart';

class TriviaQuestionIcon extends StatelessWidget {
  final double size;
  final Color? color;
  const TriviaQuestionIcon({super.key, this.size = 32, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: (color ?? AppColors.stone).withOpacity(0.1),
        borderRadius: BorderRadius.circular(size * 0.25),
        border: Border.all(color: (color ?? AppColors.stone).withOpacity(0.2), width: 1),
      ),
      child: Center(
        child: Text(
          '?',
          style: TextStyle(
            fontSize: size * 0.6,
            fontWeight: FontWeight.bold,
            color: color ?? AppColors.stone,
            fontFamily: 'Outfit',
          ),
        ),
      ),
    );
  }
}

class TiletDivider extends StatelessWidget {
  final Color? color;
  final double height;
  const TiletDivider({super.key, this.color, this.height = 18});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: CustomPaint(
        painter: _TiletPainter(color: color ?? AppColors.stone),
        size: Size.infinite,
      ),
    );
  }
}

class _TiletPainter extends CustomPainter {
  final Color color;
  _TiletPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    final cy = size.height / 2;
    final step = 12.0;
    final amp = 4.0;
    for (double x = 0; x < size.width; x += step) {
      final cx = x + step / 2;
      final path = Path()
        ..moveTo(cx - amp, cy)
        ..lineTo(cx, cy - amp)
        ..lineTo(cx + amp, cy)
        ..lineTo(cx, cy + amp)
        ..close();
      canvas.drawPath(path, paint);
    }
    canvas.drawLine(Offset(0, cy), Offset(size.width, cy), paint..color = color.withOpacity(0.35));
  }

  @override
  bool shouldRepaint(covariant _TiletPainter oldDelegate) => oldDelegate.color != color;
}

class StelaIcon extends StatelessWidget {
  final double size;
  final Color color;
  const StelaIcon({super.key, this.size = 24, this.color = AppColors.stone});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _StelaPainter(color: color)),
    );
  }
}

class _StelaPainter extends CustomPainter {
  final Color color;
  _StelaPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.35, h)
      ..lineTo(w * 0.65, h)
      ..lineTo(w * 0.62, h * 0.18)
      ..lineTo(w * 0.5, h * 0.04)
      ..lineTo(w * 0.38, h * 0.18)
      ..close();
    canvas.drawPath(path, paint);
    final stroke = Paint()
      ..color = color.withOpacity(0.4)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    for (int i = 1; i < 6; i++) {
      final y = h * 0.18 + (h * 0.82 / 6) * i;
      canvas.drawLine(Offset(w * 0.4, y), Offset(w * 0.6, y), stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _StelaPainter old) => old.color != color;
}

class TorGaashaIcon extends StatelessWidget {
  final double size;
  final Color? color;
  const TorGaashaIcon({super.key, this.size = 100, this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TorGaashaGlassPainter(color: color ?? Colors.white.withOpacity(0.5))),
    );
  }
}

class _TorGaashaGlassPainter extends CustomPainter {
  final Color color;
  _TorGaashaGlassPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);
    
    // 1. Draw Crossed Glass Spears (Tor) first so shield sits partly over them
    final spearPaint = Paint()
      ..color = color.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    
    final tipPaint = Paint()
      ..color = color.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    void drawSpear(Offset start, Offset end) {
      // Draw spear shaft
      canvas.drawLine(start, end, spearPaint);
      
      // Compute vector direction
      final dx = end.dx - start.dx;
      final dy = end.dy - start.dy;
      final len = Offset(dx, dy).distance;
      if (len < 0.1) return;
      
      // Unit vectors along spear (ux, uy) and perpendicular (px, py)
      final ux = dx / len;
      final uy = dy / len;
      final px = -uy;
      final py = ux;
      
      const tipLen = 14.0;
      const wingWidth = 5.5;
      const wingOffset = 4.0;
      
      // Define points of spear head relative to the shaft end
      final tipPoint = Offset(end.dx + ux * tipLen, end.dy + uy * tipLen);
      final rightWing = Offset(end.dx - ux * wingOffset + px * wingWidth, end.dy - uy * wingOffset + py * wingWidth);
      final leftWing = Offset(end.dx - ux * wingOffset - px * wingWidth, end.dy - uy * wingOffset - py * wingWidth);
      
      final tipPath = Path()
        ..moveTo(end.dx, end.dy)
        ..lineTo(rightWing.dx, rightWing.dy)
        ..lineTo(tipPoint.dx, tipPoint.dy)
        ..lineTo(leftWing.dx, leftWing.dy)
        ..close();
        
      canvas.drawPath(tipPath, tipPaint);
      canvas.drawPath(tipPath, Paint()..color = color.withOpacity(0.35)..style = PaintingStyle.stroke..strokeWidth = 1.0);
    }

    // Left-to-Right Spear
    drawSpear(Offset(w * 0.12, h * 0.88), Offset(w * 0.88, h * 0.12));
    // Right-to-Left Spear
    drawSpear(Offset(w * 0.88, h * 0.88), Offset(w * 0.12, h * 0.12));

    // 2. Draw Glass Shield (Gaasha) over the crossed spears
    final shieldPaint = Paint()
      ..color = color.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    
    final shieldBorderPaint = Paint()
      ..color = color.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Draw the main shield oval (centered, taking 65% width and 82% height of the square box)
    final shieldRect = Rect.fromCenter(center: center, width: w * 0.62, height: h * 0.82);
    
    // Draw Shield Shadow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx, center.dy + 4), width: w * 0.62, height: h * 0.82),
      Paint()..color = Colors.black.withOpacity(0.12)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    
    canvas.drawOval(shieldRect, shieldPaint);
    canvas.drawOval(shieldRect, shieldBorderPaint);

    // Inner patterns (Tilet-inspired nested rings)
    for (var i = 1; i <= 3; i++) {
      canvas.drawOval(
        Rect.fromCenter(center: center, width: (w * 0.62) * (1 - i * 0.24), height: (h * 0.82) * (1 - i * 0.24)),
        Paint()..color = color.withOpacity(0.15)..style = PaintingStyle.stroke..strokeWidth = 1.0
      );
    }

    // Central core accent dot
    canvas.drawCircle(center, 4, Paint()..color = color.withOpacity(0.6)..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant _TorGaashaGlassPainter old) => old.color != color;
}
