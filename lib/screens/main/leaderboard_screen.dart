import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hangify/config/theme.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  int _selectedTab = 0;
  
  // Mock leaderboard data
  final List<LeaderboardEntry> _xpLeaderboard = [
    LeaderboardEntry(
      rank: 1,
      username: 'hangout_master',
      avatar: 'J',
      xp: 1250,
      level: 13,
      weeklyStreak: 5,
      monthlyStreak: 3,
      badges: ['Weekend Warrior', 'Brunch Master', 'Social Butterfly'],
    ),
    LeaderboardEntry(
      rank: 2,
      username: 'party_animal',
      avatar: 'P',
      xp: 980,
      level: 10,
      weeklyStreak: 4,
      monthlyStreak: 2,
      badges: ['Weekend Warrior', 'Party Starter'],
    ),
    LeaderboardEntry(
      rank: 3,
      username: 'adventure_seeker',
      avatar: 'A',
      xp: 850,
      level: 9,
      weeklyStreak: 3,
      monthlyStreak: 2,
      badges: ['Adventure Seeker', 'Nature Lover'],
    ),
    LeaderboardEntry(
      rank: 4,
      username: 'coffee_lover',
      avatar: 'C',
      xp: 720,
      level: 8,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Brunch Master'],
    ),
    LeaderboardEntry(
      rank: 5,
      username: 'movie_buff',
      avatar: 'M',
      xp: 650,
      level: 7,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Movie Enthusiast'],
    ),
  ];

  final List<LeaderboardEntry> _streakLeaderboard = [
    LeaderboardEntry(
      rank: 1,
      username: 'hangout_master',
      avatar: 'J',
      xp: 1250,
      level: 13,
      weeklyStreak: 5,
      monthlyStreak: 3,
      badges: ['Weekend Warrior', 'Brunch Master', 'Social Butterfly'],
    ),
    LeaderboardEntry(
      rank: 2,
      username: 'party_animal',
      avatar: 'P',
      xp: 980,
      level: 10,
      weeklyStreak: 4,
      monthlyStreak: 2,
      badges: ['Weekend Warrior', 'Party Starter'],
    ),
    LeaderboardEntry(
      rank: 3,
      username: 'adventure_seeker',
      avatar: 'A',
      xp: 850,
      level: 9,
      weeklyStreak: 3,
      monthlyStreak: 2,
      badges: ['Adventure Seeker', 'Nature Lover'],
    ),
    LeaderboardEntry(
      rank: 4,
      username: 'coffee_lover',
      avatar: 'C',
      xp: 720,
      level: 8,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Brunch Master'],
    ),
    LeaderboardEntry(
      rank: 5,
      username: 'movie_buff',
      avatar: 'M',
      xp: 650,
      level: 7,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Movie Enthusiast'],
    ),
  ];

  final List<LeaderboardEntry> _badgeLeaderboard = [
    LeaderboardEntry(
      rank: 1,
      username: 'hangout_master',
      avatar: 'J',
      xp: 1250,
      level: 13,
      weeklyStreak: 5,
      monthlyStreak: 3,
      badges: ['Weekend Warrior', 'Brunch Master', 'Social Butterfly'],
    ),
    LeaderboardEntry(
      rank: 2,
      username: 'adventure_seeker',
      avatar: 'A',
      xp: 850,
      level: 9,
      weeklyStreak: 3,
      monthlyStreak: 2,
      badges: ['Adventure Seeker', 'Nature Lover', 'Mountain Climber'],
    ),
    LeaderboardEntry(
      rank: 3,
      username: 'party_animal',
      avatar: 'P',
      xp: 980,
      level: 10,
      weeklyStreak: 4,
      monthlyStreak: 2,
      badges: ['Weekend Warrior', 'Party Starter'],
    ),
    LeaderboardEntry(
      rank: 4,
      username: 'coffee_lover',
      avatar: 'C',
      xp: 720,
      level: 8,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Brunch Master', 'Coffee Connoisseur'],
    ),
    LeaderboardEntry(
      rank: 5,
      username: 'movie_buff',
      avatar: 'M',
      xp: 650,
      level: 7,
      weeklyStreak: 2,
      monthlyStreak: 1,
      badges: ['Movie Enthusiast'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              _showLeaderboardInfo();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton(0, 'XP', Icons.star),
                ),
                Expanded(
                  child: _buildTabButton(1, 'Streaks', Icons.local_fire_department),
                ),
                Expanded(
                  child: _buildTabButton(2, 'Badges', Icons.emoji_events),
                ),
              ],
            ),
          ),

          // Leaderboard Content
          Expanded(
            child: _buildLeaderboardContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(int index, String label, IconData icon) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardContent() {
    List<LeaderboardEntry> currentLeaderboard;
    String title;
    String subtitle;

    switch (_selectedTab) {
      case 0:
        currentLeaderboard = _xpLeaderboard;
        title = 'XP Leaderboard';
        subtitle = 'Ranked by total experience points';
        break;
      case 1:
        currentLeaderboard = _streakLeaderboard;
        title = 'Streak Leaderboard';
        subtitle = 'Ranked by weekly and monthly streaks';
        break;
      case 2:
        currentLeaderboard = _badgeLeaderboard;
        title = 'Badge Leaderboard';
        subtitle = 'Ranked by total badges earned';
        break;
      default:
        currentLeaderboard = _xpLeaderboard;
        title = 'XP Leaderboard';
        subtitle = 'Ranked by total experience points';
    }

    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Leaderboard List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: currentLeaderboard.length,
            itemBuilder: (context, index) {
              final entry = currentLeaderboard[index];
              return _buildLeaderboardItem(entry, index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(LeaderboardEntry entry, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Rank
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getRankColor(entry.rank),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${entry.rank}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: AppTheme.primaryColor.withOpacity(0.2),
              child: Text(
                entry.avatar,
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),

            // User Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.username,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'Level ${entry.level}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_selectedTab == 0)
                        Text(
                          '${entry.xp} XP',
                          style: TextStyle(
                            color: AppTheme.accentColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      else if (_selectedTab == 1)
                        Text(
                          '${entry.weeklyStreak}w • ${entry.monthlyStreak}m',
                          style: TextStyle(
                            color: AppTheme.warningColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      else
                        Text(
                          '${entry.badges.length} badges',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Badge Preview
            if (entry.badges.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.emoji_events,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey[400]!;
      case 3:
        return Colors.brown[300]!;
      default:
        return AppTheme.primaryColor;
    }
  }

  void _showLeaderboardInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leaderboard Info'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🏆 XP Leaderboard:'),
            Text('• Earn XP by creating events, attending hangouts, and more'),
            SizedBox(height: 8),
            Text('🔥 Streak Leaderboard:'),
            Text('• Weekly: Participate in at least 1 hangout per week'),
            Text('• Monthly: Plan 1+ hangouts per month'),
            SizedBox(height: 8),
            Text('🏅 Badge Leaderboard:'),
            Text('• Unlock badges by completing challenges and milestones'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }
}

class LeaderboardEntry {
  final int rank;
  final String username;
  final String avatar;
  final int xp;
  final int level;
  final int weeklyStreak;
  final int monthlyStreak;
  final List<String> badges;

  LeaderboardEntry({
    required this.rank,
    required this.username,
    required this.avatar,
    required this.xp,
    required this.level,
    required this.weeklyStreak,
    required this.monthlyStreak,
    required this.badges,
  });
}

