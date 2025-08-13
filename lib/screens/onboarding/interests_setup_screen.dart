import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';

class Interest {
  final String name;
  final IconData icon;
  final String emoji;
  final String category;

  Interest({
    required this.name,
    required this.icon,
    required this.emoji,
    required this.category,
  });
}

class InterestsSetupScreen extends StatefulWidget {
  const InterestsSetupScreen({super.key});

  @override
  State<InterestsSetupScreen> createState() => _InterestsSetupScreenState();
}

class _InterestsSetupScreenState extends State<InterestsSetupScreen> {
  final Set<String> _selectedInterests = {};

  final List<Interest> _allInterests = [
    // Food & Drinks
    Interest(
      name: 'Coffee & Cafés',
      icon: Icons.local_cafe,
      emoji: '☕',
      category: 'Food & Drinks',
    ),
    Interest(
      name: 'Restaurants',
      icon: Icons.restaurant,
      emoji: '🍽️',
      category: 'Food & Drinks',
    ),
    Interest(
      name: 'Bars & Pubs',
      icon: Icons.local_bar,
      emoji: '🍺',
      category: 'Food & Drinks',
    ),
    Interest(
      name: 'Food Tours',
      icon: Icons.food_bank,
      emoji: '🍕',
      category: 'Food & Drinks',
    ),

    // Entertainment
    Interest(
      name: 'Movies',
      icon: Icons.movie,
      emoji: '🎬',
      category: 'Entertainment',
    ),
    Interest(
      name: 'Gaming',
      icon: Icons.games,
      emoji: '🎮',
      category: 'Entertainment',
    ),
    Interest(
      name: 'Board Games',
      icon: Icons.casino,
      emoji: '🎲',
      category: 'Entertainment',
    ),
    Interest(
      name: 'Karaoke',
      icon: Icons.mic,
      emoji: '🎤',
      category: 'Entertainment',
    ),
    Interest(
      name: 'Escape Rooms',
      icon: Icons.lock,
      emoji: '🔐',
      category: 'Entertainment',
    ),

    // Outdoor & Sports
    Interest(
      name: 'Hiking',
      icon: Icons.hiking,
      emoji: '🏔️',
      category: 'Outdoor & Sports',
    ),
    Interest(
      name: 'Beach',
      icon: Icons.beach_access,
      emoji: '🏖️',
      category: 'Outdoor & Sports',
    ),
    Interest(
      name: 'Sports',
      icon: Icons.sports_soccer,
      emoji: '⚽',
      category: 'Outdoor & Sports',
    ),
    Interest(
      name: 'Cycling',
      icon: Icons.directions_bike,
      emoji: '🚴',
      category: 'Outdoor & Sports',
    ),
    Interest(
      name: 'Picnics',
      icon: Icons.forest,
      emoji: '🧺',
      category: 'Outdoor & Sports',
    ),

    // Culture & Arts
    Interest(
      name: 'Museums',
      icon: Icons.museum,
      emoji: '🏛️',
      category: 'Culture & Arts',
    ),
    Interest(
      name: 'Art Galleries',
      icon: Icons.art_track,
      emoji: '🎨',
      category: 'Culture & Arts',
    ),
    Interest(
      name: 'Concerts',
      icon: Icons.music_note,
      emoji: '🎵',
      category: 'Culture & Arts',
    ),
    Interest(
      name: 'Theater',
      icon: Icons.theater_comedy,
      emoji: '🎭',
      category: 'Culture & Arts',
    ),

    // Social
    Interest(
      name: 'Parties',
      icon: Icons.celebration,
      emoji: '🎉',
      category: 'Social',
    ),
    Interest(
      name: 'Networking',
      icon: Icons.people,
      emoji: '🤝',
      category: 'Social',
    ),
    Interest(
      name: 'Book Clubs',
      icon: Icons.book,
      emoji: '📚',
      category: 'Social',
    ),
    Interest(
      name: 'Language Exchange',
      icon: Icons.language,
      emoji: '🗣️',
      category: 'Social',
    ),

    // Wellness
    Interest(
      name: 'Yoga',
      icon: Icons.self_improvement,
      emoji: '🧘',
      category: 'Wellness',
    ),
    Interest(
      name: 'Meditation',
      icon: Icons.psychology,
      emoji: '🧠',
      category: 'Wellness',
    ),
    Interest(
      name: 'Spa & Wellness',
      icon: Icons.spa,
      emoji: '💆',
      category: 'Wellness',
    ),

    // Shopping & Markets
    Interest(
      name: 'Shopping',
      icon: Icons.shopping_bag,
      emoji: '🛍️',
      category: 'Shopping & Markets',
    ),
    Interest(
      name: 'Flea Markets',
      icon: Icons.store,
      emoji: '🏪',
      category: 'Shopping & Markets',
    ),
    Interest(
      name: 'Craft Fairs',
      icon: Icons.handyman,
      emoji: '🔨',
      category: 'Shopping & Markets',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final categories = _allInterests.map((i) => i.category).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Interests'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.secondaryColor.withOpacity(0.05),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Icon(Icons.favorite, size: 64, color: AppTheme.primaryColor),
                  const SizedBox(height: 16),
                  const Text(
                    'What do you love to do?',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select your interests to get personalized hangout suggestions',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${_selectedInterests.length} interests selected',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Interests by category
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final categoryInterests =
                      _allInterests
                          .where((interest) => interest.category == category)
                          .toList();

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ExpansionTile(
                      title: Text(
                        category,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(
                        '${categoryInterests.where((i) => _selectedInterests.contains(i.name)).length}/${categoryInterests.length} selected',
                      ),
                      leading: Icon(
                        _getCategoryIcon(category),
                        color: AppTheme.primaryColor,
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                categoryInterests.map((interest) {
                                  final isSelected = _selectedInterests
                                      .contains(interest.name);

                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        if (isSelected) {
                                          _selectedInterests.remove(
                                            interest.name,
                                          );
                                        } else {
                                          _selectedInterests.add(interest.name);
                                        }
                                      });
                                    },
                                    borderRadius: BorderRadius.circular(20),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            isSelected
                                                ? AppTheme.primaryColor
                                                : Colors.grey[100],
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color:
                                              isSelected
                                                  ? AppTheme.primaryColor
                                                  : Colors.grey[300]!,
                                          width: isSelected ? 2 : 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            interest.emoji,
                                            style: const TextStyle(
                                              fontSize: 16,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            interest.name,
                                            style: TextStyle(
                                              color:
                                                  isSelected
                                                      ? Colors.white
                                                      : Colors.black87,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Continue button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed:
                      _selectedInterests.isNotEmpty
                          ? () => context.go('/')
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Complete Setup',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Food & Drinks':
        return Icons.restaurant;
      case 'Entertainment':
        return Icons.movie;
      case 'Outdoor & Sports':
        return Icons.hiking;
      case 'Culture & Arts':
        return Icons.museum;
      case 'Social':
        return Icons.people;
      case 'Wellness':
        return Icons.self_improvement;
      case 'Shopping & Markets':
        return Icons.shopping_bag;
      default:
        return Icons.favorite;
    }
  }
}
