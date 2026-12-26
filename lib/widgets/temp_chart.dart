import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';

class TempChart extends StatelessWidget {
  final List<HourPoint> points;
  final Color color;

  const TempChart({super.key, required this.points, required this.color});

  @override
  Widget build(BuildContext context) {
    if (points.length < 2) {
      return const SizedBox(height: 150, child: Center(child: Text('Not enough readings yet')));
    }
    return SizedBox(height: 170, child: CustomPaint(painter: _ChartPainter(points, color, Theme.of(context).colorScheme.outline), size: Size.infinite));
  }
}

class _ChartPainter extends CustomPainter {
  final List<HourPoint> points;
  final Color color;
  final Color textColor;

  _ChartPainter(this.points, this.color, this.textColor);

  @override
  void paint(Canvas canvas, Size size) {
    const top = 22.0, bottom = 22.0;
    final values = points.map((p) => p.temperature).toList();
    final minV = values.reduce((a, b) => a < b ? a : b) - 1;
    final maxV = values.reduce((a, b) => a > b ? a : b) + 1;
    final h = size.height - top - bottom;
    final step = size.width / (points.length - 1);
    Offset at(int i) => Offset(i * step, top + h - (values[i] - minV) / (maxV - minV) * h);

    final line = Path()..moveTo(at(0).dx, at(0).dy);
    for (int i = 1; i < points.length; i++) {
      final p0 = at(i - 1), p1 = at(i);
      final mid = (p0.dx + p1.dx) / 2;
      line.cubicTo(mid, p0.dy, mid, p1.dy, p1.dx, p1.dy);
    }
    final area = Path.from(line)
      ..lineTo(size.width, size.height - bottom)
      ..lineTo(0, size.height - bottom)
      ..close();
    canvas.drawPath(area, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [color.withValues(alpha: 0.30), color.withValues(alpha: 0.02)]).createShader(Offset.zero & size));
    canvas.drawPath(line, Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5);

    final every = (points.length / 6).ceil();
    for (int i = 0; i < points.length; i += every) {
      final p = at(i);
      canvas.drawCircle(p, 3, Paint()..color = color);
      _text(canvas, '${values[i].round()}°', Offset(p.dx, p.dy - 16), color, FontWeight.w600);
      _text(canvas, points[i].hour, Offset(p.dx, size.height - 14), textColor, FontWeight.normal);
    }
  }

  void _text(Canvas canvas, String s, Offset center, Color c, FontWeight w) {
    final tp = TextPainter(text: TextSpan(text: s, style: TextStyle(color: c, fontSize: 11, fontWeight: w)), textDirection: TextDirection.ltr)..layout();
    var x = center.dx - tp.width / 2;
    if (x < 0) x = 0;
    tp.paint(canvas, Offset(x, center.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) => old.points != points;
}
