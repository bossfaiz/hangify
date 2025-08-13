import 'package:flutter/material.dart';

enum EventType {
  movie,
  hiking,
  cafe,
  dinner,
  party,
  sports,
  gaming,
  other;

  IconData get typeIcon {
    switch (this) {
      case EventType.movie:
        return Icons.movie;
      case EventType.hiking:
        return Icons.hiking;
      case EventType.cafe:
        return Icons.local_cafe;
      case EventType.dinner:
        return Icons.restaurant;
      case EventType.party:
        return Icons.celebration;
      case EventType.sports:
        return Icons.sports_soccer;
      case EventType.gaming:
        return Icons.games;
      case EventType.other:
        return Icons.event;
    }
  }
}

enum EventPrivacy {
  public,
  private,
  group,
}

enum RSVPStatus {
  pending,
  accepted,
  declined,
  maybe,
}

class Event {
  final String id;
  final String title;
  final String description;
  final EventType type;
  final DateTime startTime;
  final DateTime endTime;
  final String location;
  final String creatorId;
  final List<String> invitedUserIds;
  final Map<String, RSVPStatus> rsvpStatuses;
  final EventPrivacy privacy;
  final String? groupId;
  final bool isRecurring;
  final String? recurringPattern; // e.g., "weekly", "monthly", "every_friday"
  final List<String> photos;
  final DateTime createdAt;
  final DateTime updatedAt;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.creatorId,
    required this.invitedUserIds,
    required this.rsvpStatuses,
    this.privacy = EventPrivacy.public,
    this.groupId,
    this.isRecurring = false,
    this.recurringPattern,
    this.photos = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: EventType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => EventType.other,
      ),
      startTime: DateTime.parse(json['start_time']),
      endTime: DateTime.parse(json['end_time']),
      location: json['location'],
      creatorId: json['creator_id'],
      invitedUserIds: List<String>.from(json['invited_user_ids'] ?? []),
      rsvpStatuses: Map<String, RSVPStatus>.from(
        (json['rsvp_statuses'] ?? {}).map(
          (key, value) => MapEntry(
            key,
            RSVPStatus.values.firstWhere(
              (e) => e.toString().split('.').last == value,
              orElse: () => RSVPStatus.pending,
            ),
          ),
        ),
      ),
      privacy: EventPrivacy.values.firstWhere(
        (e) => e.toString().split('.').last == json['privacy'],
        orElse: () => EventPrivacy.public,
      ),
      groupId: json['group_id'],
      isRecurring: json['is_recurring'] ?? false,
      recurringPattern: json['recurring_pattern'],
      photos: List<String>.from(json['photos'] ?? []),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString().split('.').last,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
      'location': location,
      'creator_id': creatorId,
      'invited_user_ids': invitedUserIds,
      'rsvp_statuses': rsvpStatuses.map(
        (key, value) => MapEntry(key, value.toString().split('.').last),
      ),
      'privacy': privacy.toString().split('.').last,
      'group_id': groupId,
      'is_recurring': isRecurring,
      'recurring_pattern': recurringPattern,
      'photos': photos,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Event copyWith({
    String? id,
    String? title,
    String? description,
    EventType? type,
    DateTime? startTime,
    DateTime? endTime,
    String? location,
    String? creatorId,
    List<String>? invitedUserIds,
    Map<String, RSVPStatus>? rsvpStatuses,
    EventPrivacy? privacy,
    String? groupId,
    bool? isRecurring,
    String? recurringPattern,
    List<String>? photos,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      creatorId: creatorId ?? this.creatorId,
      invitedUserIds: invitedUserIds ?? this.invitedUserIds,
      rsvpStatuses: rsvpStatuses ?? this.rsvpStatuses,
      privacy: privacy ?? this.privacy,
      groupId: groupId ?? this.groupId,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringPattern: recurringPattern ?? this.recurringPattern,
      photos: photos ?? this.photos,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Get event duration
  Duration get duration => endTime.difference(startTime);

  // Check if event is today
  bool get isToday {
    final now = DateTime.now();
    return startTime.year == now.year &&
        startTime.month == now.month &&
        startTime.day == now.day;
  }

  // Check if event is upcoming
  bool get isUpcoming => startTime.isAfter(DateTime.now());

  // Check if event is past
  bool get isPast => endTime.isBefore(DateTime.now());

  // Get accepted attendees count
  int get acceptedCount {
    return rsvpStatuses.values
        .where((status) => status == RSVPStatus.accepted)
        .length;
  }

}
