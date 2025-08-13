import 'package:flutter/material.dart';

enum StoryType { photo, video, text, location }

enum StoryPrivacy { public, friends, hangoutOnly, private }

class Story {
  final String id;
  final String userId;
  final String? hangoutId;
  final StoryType type;
  final String content; // URL for media, text for text stories
  final String? caption;
  final StoryPrivacy privacy;
  final DateTime createdAt;
  final DateTime expiresAt;
  final List<String> viewerIds;
  final List<StoryReaction> reactions;
  final Map<String, dynamic>
  metadata; // Additional data like location, filters, etc.

  const Story({
    required this.id,
    required this.userId,
    this.hangoutId,
    required this.type,
    required this.content,
    this.caption,
    required this.privacy,
    required this.createdAt,
    required this.expiresAt,
    this.viewerIds = const [],
    this.reactions = const [],
    this.metadata = const {},
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);
  bool get isActive => !isExpired;
  Duration get timeRemaining => expiresAt.difference(DateTime.now());

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      hangoutId: json['hangout_id'] as String?,
      type: StoryType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => StoryType.photo,
      ),
      content: json['content'] as String,
      caption: json['caption'] as String?,
      privacy: StoryPrivacy.values.firstWhere(
        (e) => e.name == json['privacy'],
        orElse: () => StoryPrivacy.friends,
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
      expiresAt: DateTime.parse(json['expires_at'] as String),
      viewerIds: List<String>.from(json['viewer_ids'] ?? []),
      reactions:
          (json['reactions'] as List<dynamic>?)
              ?.map((e) => StoryReaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'hangout_id': hangoutId,
      'type': type.name,
      'content': content,
      'caption': caption,
      'privacy': privacy.name,
      'created_at': createdAt.toIso8601String(),
      'expires_at': expiresAt.toIso8601String(),
      'viewer_ids': viewerIds,
      'reactions': reactions.map((e) => e.toJson()).toList(),
      'metadata': metadata,
    };
  }

  Story copyWith({
    String? id,
    String? userId,
    String? hangoutId,
    StoryType? type,
    String? content,
    String? caption,
    StoryPrivacy? privacy,
    DateTime? createdAt,
    DateTime? expiresAt,
    List<String>? viewerIds,
    List<StoryReaction>? reactions,
    Map<String, dynamic>? metadata,
  }) {
    return Story(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      hangoutId: hangoutId ?? this.hangoutId,
      type: type ?? this.type,
      content: content ?? this.content,
      caption: caption ?? this.caption,
      privacy: privacy ?? this.privacy,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      viewerIds: viewerIds ?? this.viewerIds,
      reactions: reactions ?? this.reactions,
      metadata: metadata ?? this.metadata,
    );
  }
}

class StoryReaction {
  final String id;
  final String userId;
  final String reactionType; // emoji or reaction name
  final DateTime createdAt;

  const StoryReaction({
    required this.id,
    required this.userId,
    required this.reactionType,
    required this.createdAt,
  });

  factory StoryReaction.fromJson(Map<String, dynamic> json) {
    return StoryReaction(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      reactionType: json['reaction_type'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'reaction_type': reactionType,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class StoryFilter {
  final String name;
  final String icon;
  final Color color;
  final Map<String, dynamic> effects;

  const StoryFilter({
    required this.name,
    required this.icon,
    required this.color,
    this.effects = const {},
  });
}

class StoryTheme {
  final String name;
  final String description;
  final String previewImage;
  final List<StoryFilter> filters;
  final bool isPremium;

  const StoryTheme({
    required this.name,
    required this.description,
    required this.previewImage,
    required this.filters,
    this.isPremium = false,
  });
}
