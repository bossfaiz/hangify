class UserLevel {
  final String name;
  final int minXp;
  final int? maxXp;
  final List<String> perks;

  const UserLevel({
    required this.name,
    required this.minXp,
    required this.maxXp,
    required this.perks,
  });
}

class LevelCatalog {
  static const List<UserLevel> levels = [
    UserLevel(name: 'Newbie', minXp: 0, maxXp: 99, perks: ['Default features']),
    UserLevel(
      name: 'Explorer',
      minXp: 100,
      maxXp: 299,
      perks: ['Choose 1 badge'],
    ),
    UserLevel(
      name: 'Social Spark',
      minXp: 300,
      maxXp: 699,
      perks: ['Custom avatars'],
    ),
    UserLevel(
      name: 'Hangout Hero',
      minXp: 700,
      maxXp: 999,
      perks: ['Event kits access'],
    ),
    UserLevel(
      name: 'Vibe Captain',
      minXp: 1000,
      maxXp: 1499,
      perks: ['Host private events'],
    ),
    UserLevel(
      name: 'Legend',
      minXp: 1500,
      maxXp: null,
      perks: ['Free premium trial'],
    ),
  ];

  static UserLevel forXp(int xp) {
    for (final level in levels) {
      if (level.maxXp == null) return levels.last;
      if (xp >= level.minXp && xp <= level.maxXp!) return level;
    }
    return levels.first;
  }
}
