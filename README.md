# Football Street Legend

From the Streets to World Football Glory.

This repository contains an offline Flutter + Flame football career RPG with clean architecture foundations.

## Current Incremental Milestone

Implemented:
- Requested folder architecture under `lib/`
- Main career menu (Material 3 dark style)
- Playable 2D match scene with:
  - Virtual joystick movement
  - Pass / Shoot / Skill / Sprint controls
  - Field rendering with key lines
  - Ball movement and kicking physics
  - Basic opponent and goalkeeper AI movement
  - Goal detection + scoreboard + timer
- Riverpod state controller for player progression
- SQLite local persistence for player profile

## Next Milestones

1. Character creation and avatar generation
2. Training mini-games with attribute progression
3. Match event engine (cards, injuries, penalties, offside, corners)
4. Club contracts, transfer market, and league simulation
5. National team mode and trophy systems
6. Advanced UI polish, audio assets, and optimization pass

## Setup

1. Install Flutter stable.
2. Run:
   - `flutter pub get`
   - `flutter run`
3. Optional assets (placeholders expected):
   - `assets/audio/goal.wav`
   - `assets/audio/whistle.wav`
   - `assets/audio/menu_tap.wav`

## Architecture

- `core/`: constants, DI, database, services
- `models/`: domain models
- `repositories/`: data access
- `game/`: Flame gameplay components
- `ui/`: Flutter screens/widgets
