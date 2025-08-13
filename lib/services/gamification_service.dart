import 'package:hangify/models/gamification/activity_action.dart';
import 'package:hangify/models/gamification/level.dart';

class GamificationState {
  final int xp;
  final int coins;
  final int streakCount;
  final bool isPremium;
  final int coinCap; // free = 500, premium = unlimited via large cap

  const GamificationState({
    required this.xp,
    required this.coins,
    required this.streakCount,
    required this.isPremium,
    required this.coinCap,
  });

  GamificationState copyWith({
    int? xp,
    int? coins,
    int? streakCount,
    bool? isPremium,
    int? coinCap,
  }) {
    return GamificationState(
      xp: xp ?? this.xp,
      coins: coins ?? this.coins,
      streakCount: streakCount ?? this.streakCount,
      isPremium: isPremium ?? this.isPremium,
      coinCap: coinCap ?? this.coinCap,
    );
  }

  UserLevel get level => LevelCatalog.forXp(xp);
}

class GamificationService {
  GamificationState applyAction(GamificationState state, String actionKey) {
    final ActivityAction action =
        ActivityCatalog.byKey(actionKey) as ActivityAction;
    // Premium multipliers
    final double xpMultiplier = state.isPremium ? 1.2 : 1.0;
    final double coinMultiplier =
        state.isPremium && action.coins > 0
            ? (actionKey == 'keep_streak' ? 2.0 : 1.0)
            : 1.0;

    final int awardedXp = (action.xp * xpMultiplier).round();
    final int awardedCoins = (action.coins * coinMultiplier).round();

    // Special rule: streak bonus every 3rd streak
    int finalXp = awardedXp;
    int finalCoins = awardedCoins;
    if (actionKey == 'keep_streak' && (state.streakCount + 1) % 3 == 0) {
      finalXp += 10;
      finalCoins += 10;
    }

    // Enforce coin cap for free users on positive earnings
    final int nextCoins =
        action.coins >= 0
            ? _applyCoinCap(state.coins + finalCoins, state.coinCap)
            : state.coins + finalCoins; // can go negative for gifts

    return state.copyWith(
      xp: state.xp + finalXp,
      coins: nextCoins,
      streakCount:
          actionKey == 'keep_streak'
              ? state.streakCount + 1
              : state.streakCount,
    );
  }

  int _applyCoinCap(int coins, int cap) {
    if (cap <= 0) return coins; // premium unlimited
    if (coins > cap) return cap;
    return coins;
  }
}
