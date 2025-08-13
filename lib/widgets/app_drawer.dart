import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Hangify',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => context.go('/app'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => context.push('/profile'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => context.push('/settings'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.emoji_events),
              title: const Text('XP & Badges'),
              onTap: () => context.push('/feature/xp-badges'),
            ),
            ListTile(
              leading: const Icon(Icons.card_giftcard),
              title: const Text('Mystery Boxes'),
              onTap: () => context.push('/feature/mystery-boxes'),
            ),
            ListTile(
              leading: const Icon(Icons.explore),
              title: const Text('Spontaneous Hangouts'),
              onTap: () => context.push('/feature/spontaneous'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Friendship Health Score'),
              onTap: () => context.push('/feature/friendship-score'),
            ),
            ListTile(
              leading: const Icon(Icons.explore_outlined),
              title: const Text('Hangout Compass'),
              onTap: () => context.push('/feature/hangout-compass'),
            ),
            ListTile(
              leading: const Icon(Icons.radar),
              title: const Text('Hang Now Radar'),
              onTap: () => context.push('/feature/hang-now'),
            ),
            ListTile(
              leading: const Icon(Icons.map),
              title: const Text('Map View'),
              onTap: () => context.push('/feature/map-view'),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: const Text('Shared Wishlist'),
              onTap: () => context.push('/feature/wishlist'),
            ),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Sponsor Mode'),
              onTap: () => context.push('/feature/sponsor-mode'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () async {
                await Supabase.instance.client.auth.signOut();
                // Clear back stack and go to welcome
                // ignore: use_build_context_synchronously
                context.go('/welcome');
              },
            ),
          ],
        ),
      ),
    );
  }
}
