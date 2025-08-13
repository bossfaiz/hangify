class Group {
  final String id;
  final String name;
  final String description;
  final String creatorId;
  final List<String> memberIds;
  final List<String> adminIds;
  final String? avatarUrl;
  final bool isPrivate;
  final DateTime createdAt;
  final DateTime updatedAt;

  Group({
    required this.id,
    required this.name,
    required this.description,
    required this.creatorId,
    required this.memberIds,
    required this.adminIds,
    this.avatarUrl,
    this.isPrivate = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      creatorId: json['creator_id'],
      memberIds: List<String>.from(json['member_ids'] ?? []),
      adminIds: List<String>.from(json['admin_ids'] ?? []),
      avatarUrl: json['avatar_url'],
      isPrivate: json['is_private'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'creator_id': creatorId,
      'member_ids': memberIds,
      'admin_ids': adminIds,
      'avatar_url': avatarUrl,
      'is_private': isPrivate,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Group copyWith({
    String? id,
    String? name,
    String? description,
    String? creatorId,
    List<String>? memberIds,
    List<String>? adminIds,
    String? avatarUrl,
    bool? isPrivate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      creatorId: creatorId ?? this.creatorId,
      memberIds: memberIds ?? this.memberIds,
      adminIds: adminIds ?? this.adminIds,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isPrivate: isPrivate ?? this.isPrivate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Check if user is member
  bool isMember(String userId) {
    return memberIds.contains(userId);
  }

  // Check if user is admin
  bool isAdmin(String userId) {
    return adminIds.contains(userId);
  }

  // Check if user is creator
  bool isCreator(String userId) {
    return creatorId == userId;
  }

  // Get member count
  int get memberCount => memberIds.length;

  // Check if group is empty
  bool get isEmpty => memberIds.isEmpty;

  // Check if group is full (optional limit)
  bool get isFull => memberIds.length >= 100; // Example limit
}

