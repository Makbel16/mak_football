import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class FootballBallComponent extends CircleComponent with CollisionCallbacks {
  FootballBallComponent({required super.position})
      : velocity = Vector2.zero(),
        super(
          radius: 10,
          paint: Paint()..color = Colors.white,
          anchor: Anchor.center,
        );

  Vector2 velocity;
  final double friction = 0.96;
  final double stopThreshold = 4;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;
    velocity *= friction;
    if (velocity.length < stopThreshold) {
      velocity.setZero();
    }
  }

  void kick(Vector2 direction, {double power = 260}) {
    velocity = direction.normalized() * power;
  }
}
