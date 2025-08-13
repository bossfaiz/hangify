class User {
  final String id;
  final String email;
  final String username;
  final String? fullName;
  final String? avatarUrl;
  final int xp;
  final int level;
  final int weeklyStreak;
  final int monthlyStreak;
  final List<String> badges;
  final List<String> groupIds;
  final DateTime createdAt;
  final DateTime lastActive;

  User({
    required this.id,
    required this.email,
    required this.username,
    this.fullName,
    this.avatarUrl,
    this.xp = 0,
    this.level = 1,
    this.weeklyStreak = 0,
    this.monthlyStreak = 0,
    this.badges = const [],
    this.groupIds = const [],
    required this.createdAt,
    required this.lastActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      fullName: json['full_name'],
      avatarUrl: json['avatar_url'],
      xp: json['xp'] ?? 0,
      level: json['level'] ?? 1,
      weeklyStreak: json['weekly_streak'] ?? 0,
      monthlyStreak: json['monthly_streak'] ?? 0,
      badges: List<String>.from(json['badges'] ?? []),
      groupIds: List<String>.from(json['group_ids'] ?? []),
      createdAt: DateTime.parse(json['created_at']),
      lastActive: DateTime.parse(json['last_active']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'full_name': fullName,
      'avatar_url': avatarUrl,
      'xp': xp,
      'level': level,
      'weekly_streak': weeklyStreak,
      'monthly_streak': monthlyStreak,
      'badges': badges,
      'group_ids': groupIds,
      'created_at': createdAt.toIso8601String(),
      'last_active': lastActive.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? username,
    String? fullName,
    String? avatarUrl,
    int? xp,
    int? level,
    int? weeklyStreak,
    int? monthlyStreak,
    List<String>? badges,
    List<String>? groupIds,
    DateTime? createdAt,
    DateTime? lastActive,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      xp: xp ?? this.xp,
      level: level ?? this.level,
      weeklyStreak: weeklyStreak ?? this.weeklyStreak,
      monthlyStreak: monthlyStreak ?? this.monthlyStreak,
      badges: badges ?? this.badges,
      groupIds: groupIds ?? this.groupIds,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
    );
  }

  // Calculate level based on XP
  int calculateLevel() {
    return (xp / 100).floor() + 1;
  }

  // Check if user can level up
  bool canLevelUp() {
    return xp >= level * 100;
  }

  // Get XP needed for next level
  int getXpForNextLevel() {
    return level * 100 - xp;
  }
}

