import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:mak_football/game/components/ball/football_ball_component.dart';
import 'package:mak_football/game/components/field/football_field_component.dart';
import 'package:mak_football/game/components/goalkeeper/goalkeeper_component.dart';
import 'package:mak_football/game/components/opponents/opponent_player_component.dart';
import 'package:mak_football/game/components/player/street_player_component.dart';

enum MatchAction { pass, shoot, skill }

class StreetMatchGame extends FlameGame with HasCollisionDetection {
  StreetMatchGame({required this.onGoal});

  final VoidCallback onGoal;
  late final JoystickComponent joystick;
  late final StreetPlayerComponent player;
  late final FootballBallComponent ball;
  late final GoalkeeperComponent keeper;
  final ValueNotifier<Duration> matchTimer = ValueNotifier(Duration.zero);

  int playerGoals = 0;
  int aiGoals = 0;
  double elapsed = 0;
  final double matchLengthSeconds = 180;

  @override
  Color backgroundColor() => const Color(0xFF0A5721);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    final world = World();
    camera = CameraComponent.withFixedResolution(world: world, width: 1100, height: 650);
    await addAll([world, camera]);

    world.add(FootballFieldComponent(fieldSize: Vector2(1100, 650)));

    player = StreetPlayerComponent(position: Vector2(250, 325));
    ball = FootballBallComponent(position: Vector2(550, 325));
    keeper = GoalkeeperComponent(
      position: Vector2(1030, 325),
      ballProvider: () => ball.position,
    );
    world.addAll([player, ball, keeper]);

    for (var i = 0; i < 4; i++) {
      world.add(
        OpponentPlayerComponent(
          position: Vector2(650 + (i * 80), 160 + (i * 110)),
          targetProvider: () => ball.position,
        ),
      );
    }

    joystick = JoystickComponent(
      knob: CircleComponent(radius: 24, paint: Paint()..color = Colors.white),
      background: CircleComponent(
        radius: 44,
        paint: Paint()..color = Colors.white.withValues(alpha: 0.25),
      ),
      margin: const EdgeInsets.only(left: 36, bottom: 32),
      priority: 1000,
    );
    camera.viewport.add(joystick);
  }

  @override
  void update(double dt) {
    super.update(dt);
    elapsed += dt;
    matchTimer.value = Duration(seconds: elapsed.floor());

    player.movementInput.setFrom(joystick.relativeDelta);

    _keepInBounds(player.position, player.radius);
    _keepInBounds(ball.position, ball.radius);

    final toBall = ball.position - player.position;
    if (toBall.length < 30 && ball.velocity.length < 130) {
      ball.position += player.movementInput * dt * 120;
    }

    if (ball.position.x > 1080 && ball.position.y > 250 && ball.position.y < 400) {
      playerGoals += 1;
      onGoal();
      _resetKickoff();
    } else if (ball.position.x < 20 && ball.position.y > 250 && ball.position.y < 400) {
      aiGoals += 1;
      _resetKickoff();
    }
  }

  void triggerAction(MatchAction action) {
    switch (action) {
      case MatchAction.pass:
        player.pass(ball);
      case MatchAction.shoot:
        player.shoot(ball);
      case MatchAction.skill:
        player.skillMove(ball);
    }
  }

  void setSprint(bool value) {
    player.isSprinting = value;
  }

  void _keepInBounds(Vector2 position, double radius) {
    position.x = math.max(radius, math.min(1100 - radius, position.x));
    position.y = math.max(radius, math.min(650 - radius, position.y));
  }

  void _resetKickoff() {
    player.position = Vector2(250, 325);
    ball.position = Vector2(550, 325);
    ball.velocity = Vector2.zero();
  }
}
