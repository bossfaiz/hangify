import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangify/services/gamification_service.dart';

class GamificationNotifier extends StateNotifier<GamificationState> {
  final GamificationService _service;

  GamificationNotifier()
    : _service = GamificationService(),
      super(
        const GamificationState(
          xp: 0,
          coins: 0,
          streakCount: 0,
          isPremium: false,
          coinCap: 500,
        ),
      );

  void setPremium(bool premium) {
    state = state.copyWith(isPremium: premium, coinCap: premium ? 0 : 500);
  }

  void applyAction(String key) {
    state = _service.applyAction(state, key);
  }

  void giftCoins(int amount) {
    state = state.copyWith(coins: state.coins - amount);
  }
}

final gamificationProvider =
    StateNotifierProvider<GamificationNotifier, GamificationState>((ref) {
      return GamificationNotifier();
    });
