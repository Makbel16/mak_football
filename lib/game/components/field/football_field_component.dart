import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class FootballFieldComponent extends PositionComponent {
  FootballFieldComponent({required Vector2 fieldSize})
      : super(
          size: fieldSize,
          anchor: Anchor.topLeft,
          position: Vector2.zero(),
        );

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final grass = Paint()..color = const Color(0xFF167A2E);
    final lines = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRect(size.toRect(), grass);
    canvas.drawRect(size.toRect().deflate(12), lines);
    canvas.drawLine(
      Offset(size.x / 2, 12),
      Offset(size.x / 2, size.y - 12),
      lines,
    );
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 40, lines);

    final leftBox = Rect.fromLTWH(12, (size.y - 150) / 2, 90, 150);
    final rightBox = Rect.fromLTWH(size.x - 102, (size.y - 150) / 2, 90, 150);
    canvas.drawRect(leftBox, lines);
    canvas.drawRect(rightBox, lines);
  }
}
