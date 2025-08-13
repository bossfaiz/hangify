import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangify/models/gamification/store_item.dart';
import 'package:hangify/providers/gamification_provider.dart';

class StoreScreen extends ConsumerWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coins = ref.watch(gamificationProvider).coins;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const Icon(Icons.monetization_on),
                const SizedBox(width: 8),
                Text(
                  'HangCoins: $coins',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: StoreCatalog.items.length,
              itemBuilder: (context, index) {
                final item = StoreCatalog.items[index];
                final canBuy = coins >= item.cost;
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: Icon(item.icon),
                    title: Text(item.name),
                    subtitle: Text('${item.cost} coins • ${item.notes}'),
                    trailing: ElevatedButton(
                      onPressed:
                          canBuy
                              ? () => ref
                                  .read(gamificationProvider.notifier)
                                  .giftCoins(-item.cost)
                              : null,
                      child: const Text('Buy'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
