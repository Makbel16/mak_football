import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class GoalkeeperComponent extends RectangleComponent {
  GoalkeeperComponent({
    required super.position,
    required this.ballProvider,
  }) : super(
          size: Vector2(20, 56),
          paint: Paint()..color = const Color(0xFFEAB308),
          anchor: Anchor.center,
        );

  final Vector2 Function() ballProvider;
  final double reactSpeed = 135;
  double laneMinY = 170;
  double laneMaxY = 430;

  @override
  void update(double dt) {
    super.update(dt);
    final ballY = ballProvider().y;
    final dy = ballY - position.y;
    if (dy.abs() > 4) {
      position.y += dy.sign * reactSpeed * dt;
      position.y = position.y.clamp(laneMinY, laneMaxY);
    }
  }
}
