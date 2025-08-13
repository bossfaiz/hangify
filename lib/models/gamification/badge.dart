class BadgeDef {
  final String key;
  final String name;
  final String howToEarn;
  final String bonus;

  const BadgeDef({
    required this.key,
    required this.name,
    required this.howToEarn,
    required this.bonus,
  });
}

class BadgeCatalog {
  static const List<BadgeDef> badges = [
    BadgeDef(
      key: 'streak_master',
      name: 'Streak Master',
      howToEarn: '5 hangouts in a row',
      bonus: '+5 XP per streak',
    ),
    BadgeDef(
      key: 'memory_maker',
      name: 'Memory Maker',
      howToEarn: 'Upload 20+ photos',
      bonus: 'Unique avatar pack',
    ),
    BadgeDef(
      key: 'master_planner',
      name: 'Master Planner',
      howToEarn: 'Host 10 events',
      bonus: 'Event themes unlocked',
    ),
    BadgeDef(
      key: 'explorer',
      name: 'Explorer',
      howToEarn: 'Events in 5 different areas',
      bonus: 'Map pins unlocked',
    ),
    BadgeDef(
      key: 'connector',
      name: 'Connector',
      howToEarn: 'Invite 10 friends',
      bonus: 'Bonus coins',
    ),
    BadgeDef(
      key: 'brunch_beast',
      name: 'Brunch Beast',
      howToEarn: 'Host 3 food-based events',
      bonus: 'Brunch kit',
    ),
    BadgeDef(
      key: 'comeback_king',
      name: 'Comeback King',
      howToEarn: 'Rejoin after 30+ days off + plan event',
      bonus: 'Comeback badge',
    ),
    BadgeDef(
      key: 'wildcard',
      name: 'Wildcard',
      howToEarn: 'Randomly awarded for fun interactions',
      bonus: 'Mystery prize',
    ),
  ];
}
