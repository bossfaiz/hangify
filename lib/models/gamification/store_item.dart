import 'package:flutter/material.dart';

class StoreItem {
  final String key;
  final String name;
  final int cost;
  final String notes;
  final IconData icon;

  const StoreItem({
    required this.key,
    required this.name,
    required this.cost,
    required this.notes,
    required this.icon,
  });
}

class StoreCatalog {
  static const List<StoreItem> items = [
    StoreItem(
      key: 'avatar_pack',
      name: 'Avatar Pack (themed)',
      cost: 150,
      notes: 'Beach, horror, classic',
      icon: Icons.face_retouching_natural,
    ),
    StoreItem(
      key: 'badge_bundle',
      name: 'Badge Bundle',
      cost: 100,
      notes: '3 random collectible badges',
      icon: Icons.workspace_premium,
    ),
    StoreItem(
      key: 'event_kit',
      name: 'Event Kit (Game Night)',
      cost: 200,
      notes: 'Templates, icons, polls',
      icon: Icons.extension,
    ),
    StoreItem(
      key: 'custom_theme',
      name: 'Custom Event Theme',
      cost: 80,
      notes: 'Change UI for an event',
      icon: Icons.palette,
    ),
    StoreItem(
      key: 'unlock_group',
      name: 'Unlock Extra Group',
      cost: 250,
      notes: 'For free users',
      icon: Icons.group_add,
    ),
    StoreItem(
      key: 'surprise_box',
      name: 'Send Surprise Box',
      cost: 100,
      notes: 'Gacha-style gift',
      icon: Icons.card_giftcard,
    ),
    StoreItem(
      key: 'ai_token',
      name: 'AI Smart Suggestion Token',
      cost: 50,
      notes: 'Suggest smart hangout plan',
      icon: Icons.smart_toy,
    ),
    StoreItem(
      key: 'memory_rewind',
      name: 'Memory Rewind (Auto Video)',
      cost: 120,
      notes: 'Turn photos into a reel',
      icon: Icons.movie_creation,
    ),
    StoreItem(
      key: 'bill_split_premium',
      name: 'Bill Split Premium Style',
      cost: 30,
      notes: 'Voice notes, fun visuals',
      icon: Icons.request_quote,
    ),
  ];
}
