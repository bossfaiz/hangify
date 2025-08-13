import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangify/providers/gamification_provider.dart';

class MysteryBoxesScreen extends ConsumerStatefulWidget {
  const MysteryBoxesScreen({super.key});

  @override
  ConsumerState<MysteryBoxesScreen> createState() => _MysteryBoxesScreenState();
}

class _MysteryBoxesScreenState extends ConsumerState<MysteryBoxesScreen> {
  String? lastReward;

  @override
  Widget build(BuildContext context) {
    final coins = ref.watch(gamificationProvider).coins;
    return Scaffold(
      appBar: AppBar(title: const Text('Mystery Boxes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'HangCoins: $coins',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: coins >= 100 ? _openBox : null,
              icon: const Icon(Icons.card_giftcard),
              label: const Text('Open Box (100 coins)'),
            ),
            const SizedBox(height: 16),
            if (lastReward != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(lastReward!),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _openBox() {
    // Spend coins
    ref.read(gamificationProvider.notifier).giftCoins(-100);

    // Random reward: XP boost, coins, or badge placeholder
    final r = Random().nextInt(3);
    if (r == 0) {
      ref.read(gamificationProvider.notifier).applyAction('photo_of_week');
      setState(() => lastReward = 'You got XP boost (+50 XP, +30 coins)!');
    } else if (r == 1) {
      ref.read(gamificationProvider.notifier).applyAction('split_bill_fair');
      ref.read(gamificationProvider.notifier).applyAction('split_bill_fair');
      setState(() => lastReward = 'Bonus coins from finance tools!');
    } else {
      setState(() => lastReward = 'Rare badge unlocked (placeholder)!');
    }
  }
}
