import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hangify/config/supabase_config.dart';
import 'package:hangify/screens/auth/login_screen.dart';
import 'package:hangify/screens/auth/signup_screen.dart';
import 'package:hangify/screens/auth/welcome_screen.dart';
import 'package:hangify/screens/onboarding/personality_quiz_screen.dart';
import 'package:hangify/screens/onboarding/availability_setup_screen.dart';
import 'package:hangify/screens/onboarding/interests_setup_screen.dart';
import 'package:hangify/screens/main/main_scaffold.dart';
import 'package:hangify/screens/profile/profile_screen.dart';
import 'package:hangify/screens/settings/settings_screen.dart';
import 'package:hangify/screens/gamification/xp_badges_screen.dart';
import 'package:hangify/screens/rewards/mystery_boxes_screen.dart';
import 'package:hangify/widgets/feature_placeholder.dart';
import 'package:hangify/providers/auth_provider.dart';
import 'package:hangify/screens/friends/friends_screen.dart';
import 'package:hangify/screens/polls/poll_scheduler_screen.dart';
import 'package:hangify/screens/planner/smart_planner_screen.dart';
import 'package:hangify/screens/bills/split_bills_screen.dart';
import 'package:hangify/screens/stories/stories_screen.dart';
import 'package:hangify/screens/radar/radar_map_screen.dart';
import 'package:hangify/screens/hangai/hangai_bot_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/welcome',
    refreshListenable: GoRouterRefreshStream(supabaseAuthStream),
    redirect: (context, state) {
      final session = Supabase.instance.client.auth.currentSession;
      final path = state.uri.path;

      // Public routes that don't require authentication
      final isPublic =
          path == '/welcome' ||
          path == '/login' ||
          path == '/signup' ||
          path == '/personality-quiz' ||
          path == '/availability-setup' ||
          path == '/interests-setup';

      // If no session and trying to access private route, redirect to welcome
      if (session == null && !isPublic) {
        return '/welcome';
      }

      // If has session and on welcome/login/signup, redirect to main app
      if (session != null &&
          (path == '/welcome' || path == '/login' || path == '/signup')) {
        return '/';
      }

      // If has session and on onboarding, redirect to main app (skip onboarding for now)
      if (session != null &&
          (path == '/personality-quiz' ||
              path == '/availability-setup' ||
              path == '/interests-setup')) {
        return '/';
      }

      return null; // No redirect needed
    },
    routes: [
      // Auth & Onboarding Routes
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/personality-quiz',
        builder: (context, state) => const PersonalityQuizScreen(),
      ),
      GoRoute(
        path: '/availability-setup',
        builder: (context, state) => const AvailabilitySetupScreen(),
      ),
      GoRoute(
        path: '/interests-setup',
        builder: (context, state) => const InterestsSetupScreen(),
      ),

      // Main App Routes (require authentication)
      GoRoute(path: '/', builder: (context, state) => const MainScaffold()),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),

      // Feature Routes
      GoRoute(
        path: '/friends',
        builder: (context, state) => const FriendsScreen(),
      ),
      GoRoute(
        path: '/feature/poll-scheduler',
        builder: (context, state) => const PollSchedulerScreen(),
      ),
      GoRoute(
        path: '/feature/smart-planner',
        builder: (context, state) => const SmartPlannerScreen(),
      ),
      GoRoute(
        path: '/feature/split',
        builder: (context, state) => const SplitBillsScreen(),
      ),
      GoRoute(
        path: '/feature/xp-badges',
        builder: (context, state) => const XpBadgesScreen(),
      ),
      GoRoute(
        path: '/feature/mystery-boxes',
        builder: (context, state) => const MysteryBoxesScreen(),
      ),

      // Advanced Features
      GoRoute(
        path: '/feature/stories',
        builder: (context, state) => const StoriesScreen(),
      ),
      GoRoute(
        path: '/feature/radar-map',
        builder: (context, state) => const RadarMapScreen(),
      ),
      GoRoute(
        path: '/feature/hangai-bot',
        builder: (context, state) => const HangAIBotScreen(),
      ),

      // Feature placeholders
      GoRoute(
        path: '/feature/discover',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Discover',
              description:
                  'Upcoming public hangouts and personalized suggestions',
              icon: Icons.explore,
            ),
      ),
      GoRoute(
        path: '/feature/radar',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Explore Radar',
              description: 'See who is nearby and free to hang out',
              icon: Icons.radar,
            ),
      ),
      GoRoute(
        path: '/feature/hangai',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'HangAI Bot',
              description:
                  'Ask for ideas, plan events, and get smart suggestions',
              icon: Icons.chat_bubble,
            ),
      ),
      GoRoute(
        path: '/feature/spontaneous',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Spontaneous Hangouts',
              description: 'Suggest nearby friends and locations with bonus XP',
              icon: Icons.flash_on,
            ),
      ),
      GoRoute(
        path: '/feature/friendship-score',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Friendship Health Score',
              description: 'Visualize closeness based on interactions',
              icon: Icons.favorite,
            ),
      ),
      GoRoute(
        path: '/feature/hangout-compass',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Hangout Compass',
              description: 'Match by hangout style and vibes',
              icon: Icons.explore,
            ),
      ),
      GoRoute(
        path: '/feature/hang-now',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Hang Now Radar',
              description: 'See who is nearby and free now',
              icon: Icons.radar,
            ),
      ),
      GoRoute(
        path: '/feature/map-view',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Hangout Map View',
              description: 'Pins, heatmap, and suggestions',
              icon: Icons.map,
            ),
      ),
      GoRoute(
        path: '/feature/wishlist',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Shared Wishlist',
              description: 'Bucket list for your group',
              icon: Icons.list_alt,
            ),
      ),
      GoRoute(
        path: '/feature/sponsor-mode',
        builder:
            (context, state) => const FeaturePlaceholder(
              title: 'Sponsor Mode',
              description: 'Businesses sponsor perks for hangouts',
              icon: Icons.storefront,
            ),
      ),
    ],
  );
});
