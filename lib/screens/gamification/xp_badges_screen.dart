import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangify/models/gamification/activity_action.dart';
import 'package:hangify/models/gamification/level.dart';
import 'package:hangify/models/gamification/badge.dart';
import 'package:hangify/providers/gamification_provider.dart';

class XpBadgesScreen extends ConsumerWidget {
  const XpBadgesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gamificationProvider);
    final level = LevelCatalog.forXp(state.xp);

    return Scaffold(
      appBar: AppBar(title: const Text('XP & Badges')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.emoji_events, size: 48),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Level: ${level.name}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('XP: ${state.xp}'),
                        Text('Coins: ${state.coins}'),
                      ],
                    ),
                  ),
                  Switch(
                    value: state.isPremium,
                    onChanged:
                        (v) => ref
                            .read(gamificationProvider.notifier)
                            .setPremium(v),
                  ),
                  const SizedBox(width: 8),
                  const Text('Premium'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),
          const Text(
            'Quick Actions',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                ActivityCatalog.actions.take(8).map((a) {
                  return ElevatedButton.icon(
                    onPressed:
                        () => ref
                            .read(gamificationProvider.notifier)
                            .applyAction(a.key),
                    icon: Icon(a.icon, size: 18),
                    label: Text(a.label, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
          ),

          const SizedBox(height: 16),
          const Text('Badges', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                BadgeCatalog.badges
                    .map((b) => Chip(label: Text(b.name)))
                    .toList(),
          ),
        ],
      ),
    );
  }
}
