import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';
import 'package:hangify/models/event.dart';
import 'package:hangify/models/user.dart';
import 'package:hangify/widgets/event_card.dart';
import 'package:hangify/widgets/stats_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // Mock data for demonstration
  final List<Event> _upcomingEvents = [
    Event(
      id: '1',
      title: 'Movie Night',
      description: 'Watching the latest Marvel movie together!',
      type: EventType.movie,
      startTime: DateTime.now().add(const Duration(days: 2, hours: 19)),
      endTime: DateTime.now().add(const Duration(days: 2, hours: 22)),
      location: 'AMC Theater Downtown',
      creatorId: 'user1',
      invitedUserIds: ['user2', 'user3'],
      rsvpStatuses: {
        'user1': RSVPStatus.accepted,
        'user2': RSVPStatus.accepted,
        'user3': RSVPStatus.pending,
      },
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Event(
      id: '2',
      title: 'Weekend Hiking',
      description: 'Exploring the beautiful mountain trails',
      type: EventType.hiking,
      startTime: DateTime.now().add(const Duration(days: 5, hours: 8)),
      endTime: DateTime.now().add(const Duration(days: 5, hours: 16)),
      location: 'Mountain View Trail',
      creatorId: 'user2',
      invitedUserIds: ['user1', 'user3'],
      rsvpStatuses: {
        'user1': RSVPStatus.accepted,
        'user2': RSVPStatus.accepted,
        'user3': RSVPStatus.maybe,
      },
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  final User _currentUser = User(
    id: 'user1',
    email: 'user@example.com',
    username: 'hangout_master',
    fullName: 'John Doe',
    xp: 450,
    level: 5,
    weeklyStreak: 3,
    monthlyStreak: 2,
    badges: ['Weekend Warrior', 'Brunch Master'],
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
    lastActive: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Welcome back, ${_currentUser.username}!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications, color: Colors.white),
                onPressed: () {
                  // TODO: Show notifications
                },
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Section
                  Text(
                    'Your Stats',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: StatsCard(
                          title: 'Level',
                          value: '${_currentUser.level}',
                          icon: Icons.trending_up,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: StatsCard(
                          title: 'XP',
                          value: '${_currentUser.xp}',
                          icon: Icons.star,
                          color: AppTheme.accentColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: StatsCard(
                          title: 'Weekly Streak',
                          value: '${_currentUser.weeklyStreak}',
                          icon: Icons.local_fire_department,
                          color: AppTheme.warningColor,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: StatsCard(
                          title: 'Monthly Streak',
                          value: '${_currentUser.monthlyStreak}',
                          icon: Icons.calendar_month,
                          color: AppTheme.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Badges Section
                  if (_currentUser.badges.isNotEmpty) ...[
                    Text(
                      'Badges',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _currentUser.badges.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.only(right: 16),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppTheme.primaryColor.withOpacity(0.3),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.emoji_events,
                                  color: AppTheme.primaryColor,
                                  size: 24,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _currentUser.badges[index],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.primaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Quick Actions
                  Text(
                    'Quick Actions',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionCard(
                          title: 'Create Event',
                          icon: Icons.add_circle,
                          color: AppTheme.primaryColor,
                          onTap: () => context.push('/create-event'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _QuickActionCard(
                          title: 'Create Group',
                          icon: Icons.group_add,
                          color: AppTheme.secondaryColor,
                          onTap: () => context.push('/create-group'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Upcoming Events
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Upcoming Events',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Navigate to calendar
                          setState(() {
                            // This would normally navigate to calendar tab
                          });
                        },
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_upcomingEvents.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.event_busy,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No upcoming events',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Create your first event to get started!',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[500],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  else
                    ..._upcomingEvents.map((event) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: EventCard(event: event),
                    )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                icon,
                size: 32,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

