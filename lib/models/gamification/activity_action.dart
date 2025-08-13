import 'package:flutter/material.dart';

class ActivityAction {
  final String key;
  final String label;
  final int xp;
  final int coins;
  final String notes;
  final IconData icon;

  const ActivityAction({
    required this.key,
    required this.label,
    required this.xp,
    required this.coins,
    required this.notes,
    required this.icon,
  });
}

class ActivityCatalog {
  static const List<ActivityAction> actions = [
    ActivityAction(
      key: 'attend_hangout',
      label: 'Attend a hangout',
      xp: 30,
      coins: 10,
      notes: 'Must RSVP & be marked present',
      icon: Icons.event_available,
    ),
    ActivityAction(
      key: 'create_hangout',
      label: 'Create a hangout',
      xp: 20,
      coins: 5,
      notes: 'First host = bonus',
      icon: Icons.add_circle,
    ),
    ActivityAction(
      key: 'invite_friend',
      label: 'Invite a friend',
      xp: 10,
      coins: 5,
      notes: 'Friend must join',
      icon: Icons.person_add,
    ),
    ActivityAction(
      key: 'upload_photo',
      label: 'Upload a photo',
      xp: 5,
      coins: 2,
      notes: 'Limit: 5/day',
      icon: Icons.photo_camera,
    ),
    ActivityAction(
      key: 'comment_memory',
      label: 'Comment on memory',
      xp: 2,
      coins: 0,
      notes: 'Social encouragement',
      icon: Icons.mode_comment,
    ),
    ActivityAction(
      key: 'vote_poll',
      label: 'Vote in a poll',
      xp: 2,
      coins: 0,
      notes: 'Adds engagement',
      icon: Icons.how_to_vote,
    ),
    ActivityAction(
      key: 'keep_streak',
      label: 'Keep a hangout streak',
      xp: 10,
      coins: 10,
      notes: 'Bonus every 3rd streak',
      icon: Icons.local_fire_department,
    ),
    ActivityAction(
      key: 'plan_3_events_week',
      label: 'Plan 3 events in a week',
      xp: 25,
      coins: 15,
      notes: 'Weekly challenge',
      icon: Icons.event_note,
    ),
    ActivityAction(
      key: 'photo_of_week',
      label: 'Photo of the Week winner',
      xp: 50,
      coins: 30,
      notes: 'Selected by votes or admin',
      icon: Icons.star,
    ),
    ActivityAction(
      key: 'split_bill_fair',
      label: 'Split a bill (fair)',
      xp: 5,
      coins: 5,
      notes: 'Bonus for using finance tools',
      icon: Icons.request_quote,
    ),
    ActivityAction(
      key: 'gift_coin',
      label: 'Gift a HangCoin to a friend',
      xp: 2,
      coins: -2,
      notes: 'Encourages sharing',
      icon: Icons.card_giftcard,
    ),
  ];

  static ActivityAction byKey(String key) {
    return actions.firstWhere(
      (a) => a.key == key,
      orElse:
          () => const ActivityAction(
            key: 'unknown',
            label: 'Unknown',
            xp: 0,
            coins: 0,
            notes: '',
            icon: Icons.help_outline,
          ),
    );
  }
}
