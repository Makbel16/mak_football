import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class OpponentPlayerComponent extends CircleComponent {
  OpponentPlayerComponent({
    required super.position,
    required this.targetProvider,
  }) : super(
          radius: 14,
          paint: Paint()..color = const Color(0xFFF97316),
          anchor: Anchor.center,
        );

  final Vector2 Function() targetProvider;
  final double speed = 110;

  @override
  void update(double dt) {
    super.update(dt);
    final toTarget = targetProvider() - position;
    if (toTarget.length2 > 8) {
      position += toTarget.normalized() * speed * dt;
    }
  }
}
