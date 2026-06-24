import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:mak_football/game/components/ball/football_ball_component.dart';

class StreetPlayerComponent extends CircleComponent with CollisionCallbacks {
  StreetPlayerComponent({required super.position})
      : movementInput = Vector2.zero(),
        super(
          radius: 16,
          paint: Paint()..color = const Color(0xFF38BDF8),
          anchor: Anchor.center,
        );

  final Vector2 movementInput;
  double moveSpeed = 165;
  bool isSprinting = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    final speed = isSprinting ? moveSpeed * 1.45 : moveSpeed;
    if (movementInput.length2 > 0) {
      final delta = movementInput.normalized() * speed * dt;
      position += delta;
    }
  }

  void pass(FootballBallComponent ball) {
    final direction = movementInput.length2 > 0 ? movementInput : Vector2(1, 0);
    ball.kick(direction, power: 260);
  }

  void shoot(FootballBallComponent ball) {
    final direction = movementInput.length2 > 0 ? movementInput : Vector2(1, 0);
    ball.kick(direction, power: 420);
  }

  void skillMove(FootballBallComponent ball) {
    final direction = movementInput.length2 > 0 ? movementInput : Vector2(1, 0);
    ball.kick(direction, power: 320);
  }
}
