enum HangAIFeature {
  hangoutSuggestion,
  friendRecommendation,
  activityRecommendation,
  locationSuggestion,
  scheduleOptimization,
  groupDynamics,
  memorySummary,
  streakAnalysis,
}

enum HangAIContext { planning, during, after, general, social }

class HangAIMessage {
  final String id;
  final String userId;
  final bool isFromUser;
  final String content;
  final DateTime timestamp;
  final HangAIFeature? feature;
  final HangAIContext? context;
  final Map<String, dynamic> metadata;
  final List<HangAIAction>? suggestedActions;

  const HangAIMessage({
    required this.id,
    required this.userId,
    required this.isFromUser,
    required this.content,
    required this.timestamp,
    this.feature,
    this.context,
    this.metadata = const {},
    this.suggestedActions,
  });

  factory HangAIMessage.fromJson(Map<String, dynamic> json) {
    return HangAIMessage(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      isFromUser: json['is_from_user'] as bool,
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      feature:
          json['feature'] != null
              ? HangAIFeature.values.firstWhere(
                (e) => e.name == json['feature'],
                orElse: () => HangAIFeature.hangoutSuggestion,
              )
              : null,
      context:
          json['context'] != null
              ? HangAIContext.values.firstWhere(
                (e) => e.name == json['context'],
                orElse: () => HangAIContext.general,
              )
              : null,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
      suggestedActions:
          json['suggested_actions'] != null
              ? (json['suggested_actions'] as List<dynamic>)
                  .map((e) => HangAIAction.fromJson(e as Map<String, dynamic>))
                  .toList()
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'is_from_user': isFromUser,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'feature': feature?.name,
      'context': context?.name,
      'metadata': metadata,
      'suggested_actions': suggestedActions?.map((e) => e.toJson()).toList(),
    };
  }
}

class HangAIAction {
  final String id;
  final String title;
  final String description;
  final String actionType; // navigate, create, share, etc.
  final String? route;
  final Map<String, dynamic> parameters;
  final bool isPremium;

  const HangAIAction({
    required this.id,
    required this.title,
    required this.description,
    required this.actionType,
    this.route,
    this.parameters = const {},
    this.isPremium = false,
  });

  factory HangAIAction.fromJson(Map<String, dynamic> json) {
    return HangAIAction(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      actionType: json['action_type'] as String,
      route: json['route'] as String?,
      parameters: Map<String, dynamic>.from(json['parameters'] ?? {}),
      isPremium: json['is_premium'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'action_type': actionType,
      'route': route,
      'parameters': parameters,
      'is_premium': isPremium,
    };
  }
}

class HangoutSuggestion {
  final String id;
  final String title;
  final String description;
  final List<String> suggestedFriends;
  final String? suggestedLocation;
  final DateTime? suggestedTime;
  final List<String> activities;
  final double confidence; // AI confidence score 0-1
  final String reasoning;
  final Map<String, dynamic> metadata;

  const HangoutSuggestion({
    required this.id,
    required this.title,
    required this.description,
    required this.suggestedFriends,
    this.suggestedLocation,
    this.suggestedTime,
    required this.activities,
    required this.confidence,
    required this.reasoning,
    this.metadata = const {},
  });

  factory HangoutSuggestion.fromJson(Map<String, dynamic> json) {
    return HangoutSuggestion(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      suggestedFriends: List<String>.from(json['suggested_friends'] ?? []),
      suggestedLocation: json['suggested_location'] as String?,
      suggestedTime:
          json['suggested_time'] != null
              ? DateTime.parse(json['suggested_time'] as String)
              : null,
      activities: List<String>.from(json['activities'] ?? []),
      confidence: json['confidence'] as double,
      reasoning: json['reasoning'] as String,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'suggested_friends': suggestedFriends,
      'suggested_location': suggestedLocation,
      'suggested_time': suggestedTime?.toIso8601String(),
      'activities': activities,
      'confidence': confidence,
      'reasoning': reasoning,
      'metadata': metadata,
    };
  }
}

class FriendCompatibility {
  final String userId;
  final String friendId;
  final double compatibilityScore; // 0-1
  final List<String> commonInterests;
  final List<String> commonActivities;
  final List<String> suggestedHangouts;
  final String compatibilityType; // high, medium, low
  final String reasoning;
  final Map<String, dynamic> metadata;

  const FriendCompatibility({
    required this.userId,
    required this.friendId,
    required this.compatibilityScore,
    required this.commonInterests,
    required this.commonActivities,
    required this.suggestedHangouts,
    required this.compatibilityType,
    required this.reasoning,
    this.metadata = const {},
  });

  factory FriendCompatibility.fromJson(Map<String, dynamic> json) {
    return FriendCompatibility(
      userId: json['user_id'] as String,
      friendId: json['friend_id'] as String,
      compatibilityScore: json['compatibility_score'] as double,
      commonInterests: List<String>.from(json['common_interests'] ?? []),
      commonActivities: List<String>.from(json['common_activities'] ?? []),
      suggestedHangouts: List<String>.from(json['suggested_hangouts'] ?? []),
      compatibilityType: json['compatibility_type'] as String,
      reasoning: json['reasoning'] as String,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'friend_id': friendId,
      'compatibility_score': compatibilityScore,
      'common_interests': commonInterests,
      'common_activities': commonActivities,
      'suggested_hangouts': suggestedHangouts,
      'compatibility_type': compatibilityType,
      'reasoning': reasoning,
      'metadata': metadata,
    };
  }
}

class GroupDynamicsAnalysis {
  final String groupId;
  final String analysisId;
  final DateTime analyzedAt;
  final double engagementScore; // 0-1
  final List<String> activeMembers;
  final List<String> inactiveMembers;
  final List<String> suggestions;
  final String status; // healthy, needs_attention, declining
  final Map<String, dynamic> metrics;

  const GroupDynamicsAnalysis({
    required this.groupId,
    required this.analysisId,
    required this.analyzedAt,
    required this.engagementScore,
    required this.activeMembers,
    required this.inactiveMembers,
    required this.suggestions,
    required this.status,
    this.metrics = const {},
  });

  factory GroupDynamicsAnalysis.fromJson(Map<String, dynamic> json) {
    return GroupDynamicsAnalysis(
      groupId: json['group_id'] as String,
      analysisId: json['analysis_id'] as String,
      analyzedAt: DateTime.parse(json['analyzed_at'] as String),
      engagementScore: json['engagement_score'] as double,
      activeMembers: List<String>.from(json['active_members'] ?? []),
      inactiveMembers: List<String>.from(json['inactive_members'] ?? []),
      suggestions: List<String>.from(json['suggestions'] ?? []),
      status: json['status'] as String,
      metrics: Map<String, dynamic>.from(json['metrics'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group_id': groupId,
      'analysis_id': analysisId,
      'analyzed_at': analyzedAt.toIso8601String(),
      'engagement_score': engagementScore,
      'active_members': activeMembers,
      'inactive_members': inactiveMembers,
      'suggestions': suggestions,
      'status': status,
      'metrics': metrics,
    };
  }
}
