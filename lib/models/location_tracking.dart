enum LocationPrivacyMode {
  visible, // 👀 Everyone can see your location
  invisible, // 🕶️ You're hidden from others
  ghost, // 👻 Only close friends can see you
  hangout, // 🎉 Only visible during hangouts
}

enum LocationUpdateType {
  live, // Real-time GPS updates
  checkin, // Manual location check-in
  hangout, // Location during hangout
  estimated, // AI-estimated location
}

class UserLocation {
  final String id;
  final String userId;
  final double latitude;
  final double longitude;
  final String? address;
  final LocationPrivacyMode privacyMode;
  final LocationUpdateType updateType;
  final DateTime lastUpdated;
  final DateTime? expiresAt;
  final bool isActive;
  final Map<String, dynamic>
  metadata; // Additional data like battery, speed, etc.

  const UserLocation({
    required this.id,
    required this.userId,
    required this.latitude,
    required this.longitude,
    this.address,
    required this.privacyMode,
    required this.updateType,
    required this.lastUpdated,
    this.expiresAt,
    this.isActive = true,
    this.metadata = const {},
  });

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
  bool get isVisible => isActive && !isExpired;

  factory UserLocation.fromJson(Map<String, dynamic> json) {
    return UserLocation(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      address: json['address'] as String?,
      privacyMode: LocationPrivacyMode.values.firstWhere(
        (e) => e.name == json['privacy_mode'],
        orElse: () => LocationPrivacyMode.visible,
      ),
      updateType: LocationUpdateType.values.firstWhere(
        (e) => e.name == json['update_type'],
        orElse: () => LocationUpdateType.checkin,
      ),
      lastUpdated: DateTime.parse(json['last_updated'] as String),
      expiresAt:
          json['expires_at'] != null
              ? DateTime.parse(json['expires_at'] as String)
              : null,
      isActive: json['is_active'] as bool? ?? true,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'privacy_mode': privacyMode.name,
      'update_type': updateType.name,
      'last_updated': lastUpdated.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'is_active': isActive,
      'metadata': metadata,
    };
  }

  UserLocation copyWith({
    String? id,
    String? userId,
    double? latitude,
    double? longitude,
    String? address,
    LocationPrivacyMode? privacyMode,
    LocationUpdateType? updateType,
    DateTime? lastUpdated,
    DateTime? expiresAt,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return UserLocation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      privacyMode: privacyMode ?? this.privacyMode,
      updateType: updateType ?? this.updateType,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      expiresAt: expiresAt ?? this.expiresAt,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }
}

class LocationGroup {
  final String id;
  final String name;
  final List<String> memberIds;
  final List<String> adminIds;
  final LocationPrivacyMode defaultPrivacyMode;
  final bool enableProximityAlerts;
  final double proximityRadius; // in meters
  final Map<String, dynamic> settings;

  const LocationGroup({
    required this.id,
    required this.name,
    required this.memberIds,
    required this.adminIds,
    this.defaultPrivacyMode = LocationPrivacyMode.visible,
    this.enableProximityAlerts = false,
    this.proximityRadius = 1000.0, // 1km default
    this.settings = const {},
  });

  factory LocationGroup.fromJson(Map<String, dynamic> json) {
    return LocationGroup(
      id: json['id'] as String,
      name: json['name'] as String,
      memberIds: List<String>.from(json['member_ids'] ?? []),
      adminIds: List<String>.from(json['admin_ids'] ?? []),
      defaultPrivacyMode: LocationPrivacyMode.values.firstWhere(
        (e) => e.name == json['default_privacy_mode'],
        orElse: () => LocationPrivacyMode.visible,
      ),
      enableProximityAlerts: json['enable_proximity_alerts'] as bool? ?? false,
      proximityRadius: json['proximity_radius'] as double? ?? 1000.0,
      settings: Map<String, dynamic>.from(json['settings'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'member_ids': memberIds,
      'admin_ids': adminIds,
      'default_privacy_mode': defaultPrivacyMode.name,
      'enable_proximity_alerts': enableProximityAlerts,
      'proximity_radius': proximityRadius,
      'settings': settings,
    };
  }
}

class ProximityAlert {
  final String id;
  final String userId;
  final String targetUserId;
  final double distance; // in meters
  final DateTime triggeredAt;
  final bool isRead;
  final Map<String, dynamic> metadata;

  const ProximityAlert({
    required this.id,
    required this.userId,
    required this.targetUserId,
    required this.distance,
    required this.triggeredAt,
    this.isRead = false,
    this.metadata = const {},
  });

  factory ProximityAlert.fromJson(Map<String, dynamic> json) {
    return ProximityAlert(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      targetUserId: json['target_user_id'] as String,
      distance: json['distance'] as double,
      triggeredAt: DateTime.parse(json['triggered_at'] as String),
      isRead: json['is_read'] as bool? ?? false,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'target_user_id': targetUserId,
      'distance': distance,
      'triggered_at': triggeredAt.toIso8601String(),
      'is_read': isRead,
      'metadata': metadata,
    };
  }
}

class SuggestedHangoutSpot {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String category; // restaurant, park, cafe, etc.
  final double rating;
  final int reviewCount;
  final List<String> nearbyFriendIds;
  final double averageDistance; // average distance to nearby friends
  final Map<String, dynamic> metadata;

  const SuggestedHangoutSpot({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.nearbyFriendIds,
    required this.averageDistance,
    this.metadata = const {},
  });

  factory SuggestedHangoutSpot.fromJson(Map<String, dynamic> json) {
    return SuggestedHangoutSpot(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      category: json['category'] as String,
      rating: json['rating'] as double,
      reviewCount: json['review_count'] as int,
      nearbyFriendIds: List<String>.from(json['nearby_friend_ids'] ?? []),
      averageDistance: json['average_distance'] as double,
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'category': category,
      'rating': rating,
      'review_count': reviewCount,
      'nearby_friend_ids': nearbyFriendIds,
      'average_distance': averageDistance,
      'metadata': metadata,
    };
  }
}
