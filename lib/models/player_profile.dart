class PlayerProfile {
  const PlayerProfile({
    required this.name,
    required this.nationality,
    required this.age,
    required this.position,
    required this.level,
    required this.xp,
    required this.money,
    required this.fame,
    required this.fans,
    required this.pace,
    required this.shooting,
    required this.passing,
    required this.dribbling,
    required this.defending,
    required this.physical,
    required this.stamina,
    required this.vision,
    required this.freeKicks,
    required this.potential,
  });

  final String name;
  final String nationality;
  final int age;
  final String position;
  final int level;
  final int xp;
  final int money;
  final int fame;
  final int fans;
  final int pace;
  final int shooting;
  final int passing;
  final int dribbling;
  final int defending;
  final int physical;
  final int stamina;
  final int vision;
  final int freeKicks;
  final int potential;

  int get overall {
    final sum = pace +
        shooting +
        passing +
        dribbling +
        defending +
        physical +
        stamina +
        vision +
        freeKicks;
    return (sum / 9).round().clamp(1, 99);
  }

  PlayerProfile copyWith({
    String? name,
    String? nationality,
    int? age,
    String? position,
    int? level,
    int? xp,
    int? money,
    int? fame,
    int? fans,
    int? pace,
    int? shooting,
    int? passing,
    int? dribbling,
    int? defending,
    int? physical,
    int? stamina,
    int? vision,
    int? freeKicks,
    int? potential,
  }) {
    return PlayerProfile(
      name: name ?? this.name,
      nationality: nationality ?? this.nationality,
      age: age ?? this.age,
      position: position ?? this.position,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      money: money ?? this.money,
      fame: fame ?? this.fame,
      fans: fans ?? this.fans,
      pace: pace ?? this.pace,
      shooting: shooting ?? this.shooting,
      passing: passing ?? this.passing,
      dribbling: dribbling ?? this.dribbling,
      defending: defending ?? this.defending,
      physical: physical ?? this.physical,
      stamina: stamina ?? this.stamina,
      vision: vision ?? this.vision,
      freeKicks: freeKicks ?? this.freeKicks,
      potential: potential ?? this.potential,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nationality': nationality,
      'age': age,
      'position': position,
      'level': level,
      'xp': xp,
      'money': money,
      'fame': fame,
      'fans': fans,
      'pace': pace,
      'shooting': shooting,
      'passing': passing,
      'dribbling': dribbling,
      'defending': defending,
      'physical': physical,
      'stamina': stamina,
      'vision': vision,
      'freeKicks': freeKicks,
      'potential': potential,
    };
  }

  static PlayerProfile fromMap(Map<String, dynamic> map) {
    return PlayerProfile(
      name: map['name'] as String,
      nationality: map['nationality'] as String,
      age: map['age'] as int,
      position: map['position'] as String,
      level: map['level'] as int,
      xp: map['xp'] as int,
      money: map['money'] as int,
      fame: map['fame'] as int,
      fans: map['fans'] as int,
      pace: map['pace'] as int,
      shooting: map['shooting'] as int,
      passing: map['passing'] as int,
      dribbling: map['dribbling'] as int,
      defending: map['defending'] as int,
      physical: map['physical'] as int,
      stamina: map['stamina'] as int,
      vision: map['vision'] as int,
      freeKicks: map['freeKicks'] as int,
      potential: map['potential'] as int,
    );
  }

  static PlayerProfile streetRookie() {
    return const PlayerProfile(
      name: 'Street Kid',
      nationality: 'Unknown',
      age: 15,
      position: 'Forward',
      level: 1,
      xp: 0,
      money: 100,
      fame: 0,
      fans: 0,
      pace: 55,
      shooting: 50,
      passing: 49,
      dribbling: 57,
      defending: 35,
      physical: 46,
      stamina: 52,
      vision: 48,
      freeKicks: 42,
      potential: 88,
    );
  }
}
