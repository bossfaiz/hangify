import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          const Text(
            'Welcome to Hangify 👋',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Start exploring the core areas below',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),

          _QuickCard(
            title: 'Discover',
            subtitle: 'Public hangouts & suggestions',
            icon: Icons.explore,
            onTap: () => context.push('/feature/discover'),
          ),
          _QuickCard(
            title: 'Explore Radar',
            subtitle: 'Who’s nearby and free',
            icon: Icons.radar,
            onTap: () => context.push('/feature/radar'),
          ),
          _QuickCard(
            title: 'Smart Planner',
            subtitle: 'Suggest time based on availability',
            icon: Icons.smart_toy,
            onTap: () => context.push('/feature/smart-planner'),
          ),
          _QuickCard(
            title: 'Poll Scheduler',
            subtitle: 'Vote on best time/date/place',
            icon: Icons.poll,
            onTap: () => context.push('/feature/poll-scheduler'),
          ),
          _QuickCard(
            title: 'XP & Badges',
            subtitle: 'Progress, achievements, quests',
            icon: Icons.emoji_events,
            onTap: () => context.push('/feature/xp-badges'),
          ),
          _QuickCard(
            title: 'Split & Bills',
            subtitle: 'Expenses, receipts, payment status',
            icon: Icons.request_quote,
            onTap: () => context.push('/feature/split'),
          ),
          _QuickCard(
            title: 'HangAI Bot',
            subtitle: 'Ideas, Q&A, auto-planner',
            icon: Icons.chat_bubble,
            onTap: () => context.push('/feature/hangai'),
          ),
        ],
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(
            context,
          ).colorScheme.primary.withOpacity(0.15),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
