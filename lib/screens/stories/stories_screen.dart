import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';
import 'package:hangify/models/story.dart';

class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key});

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int _currentStoryIndex = 0;
  int _currentStoryPageIndex = 0;

  // Mock stories data
  final List<Story> _stories = [
    Story(
      id: '1',
      userId: 'user1',
      hangoutId: 'hangout1',
      type: StoryType.photo,
      content: 'https://example.com/photo1.jpg',
      caption: 'Amazing sunset at the beach! 🌅',
      privacy: StoryPrivacy.friends,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      expiresAt: DateTime.now().add(const Duration(hours: 46)),
      viewerIds: ['user2', 'user3'],
      reactions: [
        StoryReaction(
          id: 'r1',
          userId: 'user2',
          reactionType: '❤️',
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        ),
      ],
    ),
    Story(
      id: '2',
      userId: 'user2',
      hangoutId: 'hangout1',
      type: StoryType.video,
      content: 'https://example.com/video1.mp4',
      caption: 'Dancing in the rain! 💃',
      privacy: StoryPrivacy.hangoutOnly,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      expiresAt: DateTime.now().add(const Duration(hours: 47)),
      viewerIds: ['user1', 'user3'],
      reactions: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Stories PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentStoryIndex = index;
                _currentStoryPageIndex = 0;
              });
            },
            itemCount: _stories.length,
            itemBuilder: (context, index) {
              return _buildStoryPage(_stories[index]);
            },
          ),

          // Top Controls
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            right: 16,
            child: _buildTopControls(),
          ),

          // Bottom Controls
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 16,
            left: 16,
            right: 16,
            child: _buildBottomControls(),
          ),

          // Story Progress Indicator
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            right: 16,
            child: _buildStoryProgress(),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryPage(Story story) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Story Content
          _buildStoryContent(story),

          // Story Info Overlay
          Positioned(
            bottom: 100,
            left: 16,
            right: 16,
            child: _buildStoryInfo(story),
          ),

          // Reaction Buttons
          Positioned(
            bottom: 160,
            right: 16,
            child: _buildReactionButtons(story),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryContent(Story story) {
    switch (story.type) {
      case StoryType.photo:
        return Container(
          width: double.infinity,
          height: double.infinity,
          child: Image.network(
            story.content,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[800],
                child: const Center(
                  child: Icon(Icons.image, size: 64, color: Colors.white),
                ),
              );
            },
          ),
        );
      case StoryType.video:
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[800],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle_outline, size: 64, color: Colors.white),
                SizedBox(height: 16),
                Text(
                  'Video Story',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
        );
      case StoryType.text:
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                story.content,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      case StoryType.location:
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.grey[800],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, size: 64, color: Colors.white),
                SizedBox(height: 16),
                Text(
                  'Location Story',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
        );
    }
  }

  Widget _buildStoryInfo(Story story) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppTheme.primaryColor,
                child: const Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User Name', // Replace with actual user name
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _formatTimeAgo(story.createdAt),
                      style: TextStyle(color: Colors.grey[300], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${story.viewerIds.length} views',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (story.caption != null) ...[
            const SizedBox(height: 12),
            Text(
              story.caption!,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReactionButtons(Story story) {
    return Column(
      children: [
        _buildReactionButton('❤️', () => _addReaction(story, '❤️')),
        const SizedBox(height: 16),
        _buildReactionButton('😍', () => _addReaction(story, '😍')),
        const SizedBox(height: 16),
        _buildReactionButton('🔥', () => _addReaction(story, '🔥')),
        const SizedBox(height: 16),
        _buildReactionButton('👏', () => _addReaction(story, '👏')),
      ],
    );
  }

  Widget _buildReactionButton(String emoji, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
      ),
    );
  }

  Widget _buildTopControls() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () => _showStoryOptions(),
        ),
      ],
    );
  }

  Widget _buildBottomControls() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Reply to story...',
              hintStyle: TextStyle(color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white.withOpacity(0.2),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
            ),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        const SizedBox(width: 12),
        IconButton(
          icon: const Icon(Icons.send, color: Colors.white),
          onPressed: () => _sendReply(),
        ),
      ],
    );
  }

  Widget _buildStoryProgress() {
    return Row(
      children: List.generate(_stories.length, (index) {
        final isActive = index == _currentStoryIndex;
        return Expanded(
          child: Container(
            height: 3,
            margin: EdgeInsets.only(right: index < _stories.length - 1 ? 4 : 0),
            decoration: BoxDecoration(
              color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _addReaction(Story story, String reactionType) {
    // TODO: Implement reaction logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $reactionType reaction!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _showStoryOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.share),
                  title: const Text('Share Story'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Implement share
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.report),
                  title: const Text('Report'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Implement report
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
    );
  }

  void _sendReply() {
    // TODO: Implement reply logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reply sent!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }
}
