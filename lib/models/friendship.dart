enum FriendshipStatus { pending, accepted, blocked, declined }

class Friendship {
  final String id;
  final String userId;
  final String friendId;
  final String friendUsername;
  final String friendDisplayName;
  final String? friendAvatar;
  final FriendshipStatus status;
  final DateTime createdAt;
  final DateTime? lastInteraction;

  const Friendship({
    required this.id,
    required this.userId,
    required this.friendId,
    required this.friendUsername,
    required this.friendDisplayName,
    this.friendAvatar,
    required this.status,
    required this.createdAt,
    this.lastInteraction,
  });

  factory Friendship.fromJson(Map<String, dynamic> json) {
    return Friendship(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      friendId: json['friend_id'] as String,
      friendUsername: json['friend_username'] as String,
      friendDisplayName: json['friend_display_name'] as String,
      friendAvatar: json['friend_avatar'] as String?,
      status: FriendshipStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => FriendshipStatus.pending,
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
      lastInteraction:
          json['last_interaction'] != null
              ? DateTime.parse(json['last_interaction'] as String)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'friend_id': friendId,
      'friend_username': friendUsername,
      'friend_display_name': friendDisplayName,
      'friend_avatar': friendAvatar,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
      'last_interaction': lastInteraction?.toIso8601String(),
    };
  }

  Friendship copyWith({
    String? id,
    String? userId,
    String? friendId,
    String? friendUsername,
    String? friendDisplayName,
    String? friendAvatar,
    FriendshipStatus? status,
    DateTime? createdAt,
    DateTime? lastInteraction,
  }) {
    return Friendship(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      friendId: friendId ?? this.friendId,
      friendUsername: friendUsername ?? this.friendUsername,
      friendDisplayName: friendDisplayName ?? this.friendDisplayName,
      friendAvatar: friendAvatar ?? this.friendAvatar,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      lastInteraction: lastInteraction ?? this.lastInteraction,
    );
  }
}
