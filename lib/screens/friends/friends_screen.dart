import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';
import 'package:hangify/models/friendship.dart';
import 'package:hangify/models/group.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock data - replace with real data from providers
  final List<Friendship> _friends = [
    Friendship(
      id: '1',
      userId: 'current_user',
      friendId: 'friend1',
      friendUsername: 'alex_smith',
      friendDisplayName: 'Alex Smith',
      friendAvatar: null,
      status: FriendshipStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      lastInteraction: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Friendship(
      id: '2',
      userId: 'current_user',
      friendId: 'friend2',
      friendUsername: 'sarah_jones',
      friendDisplayName: 'Sarah Jones',
      friendAvatar: null,
      status: FriendshipStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      lastInteraction: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  final List<Group> _groups = [
    Group(
      id: 'group1',
      name: 'Weekend Warriors',
      description: 'Our weekend adventure group',
      creatorId: 'current_user',
      avatarUrl: null,
      isPrivate: false,
      memberIds: ['current_user', 'friend1', 'friend2'],
      adminIds: ['current_user'],
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    Group(
      id: 'group2',
      name: 'Coffee Club',
      description: 'Weekly coffee meetups',
      creatorId: 'friend1',
      avatarUrl: null,
      isPrivate: true,
      memberIds: ['current_user', 'friend1'],
      adminIds: ['friend1'],
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryColor.withOpacity(0.1), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(),

              // Search Bar
              _buildSearchBar(),

              // Tab Bar
              _buildTabBar(),

              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildFriendsTab(),
                    _buildGroupsTab(),
                    _buildRequestsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showQuickActions(context),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Quick Action'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => context.pop(),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              shadowColor: Colors.black.withOpacity(0.1),
              elevation: 4,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Friends & Groups',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Stay connected with your crew',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.person_add_rounded),
                onPressed: () => _showAddFriendDialog(context),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  shadowColor: Colors.black.withOpacity(0.1),
                  elevation: 4,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.group_add_rounded),
                onPressed: () => _showCreateGroupDialog(context),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  shadowColor: Colors.black.withOpacity(0.1),
                  elevation: 4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (value) {
            setState(() {
              _searchQuery = value.toLowerCase();
            });
          },
          decoration: InputDecoration(
            hintText: 'Search friends, groups...',
            prefixIcon: Icon(Icons.search_rounded, color: Colors.grey[600]),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_rounded, size: 20),
                  SizedBox(width: 8),
                  Text('Friends'),
                ],
              ),
            ),
          ),
          Tab(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.group_rounded, size: 20),
                  SizedBox(width: 8),
                  Text('Groups'),
                ],
              ),
            ),
          ),
          Tab(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_rounded, size: 20),
                  SizedBox(width: 8),
                  Text('Requests'),
                ],
              ),
            ),
          ),
        ],
        labelColor: AppTheme.primaryColor,
        unselectedLabelColor: Colors.grey[600],
        indicatorColor: AppTheme.primaryColor,
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.tab,
      ),
    );
  }

  Widget _buildFriendsTab() {
    final filteredFriends =
        _friends
            .where(
              (friend) =>
                  friend.friendDisplayName.toLowerCase().contains(
                    _searchQuery,
                  ) ||
                  friend.friendUsername.toLowerCase().contains(_searchQuery),
            )
            .toList();

    if (filteredFriends.isEmpty) {
      return _buildEmptyState(
        icon: Icons.people_outline,
        title: 'No friends found',
        subtitle: 'Try adjusting your search or add new friends',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: filteredFriends.length,
      itemBuilder: (context, index) {
        final friend = filteredFriends[index];
        return _buildFriendCard(friend);
      },
    );
  }

  Widget _buildGroupsTab() {
    final filteredGroups =
        _groups
            .where(
              (group) =>
                  group.name.toLowerCase().contains(_searchQuery) ||
                  group.description.toLowerCase().contains(_searchQuery),
            )
            .toList();

    if (filteredGroups.isEmpty) {
      return _buildEmptyState(
        icon: Icons.group,
        title: 'No groups found',
        subtitle: 'Try adjusting your search or create a new group',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: filteredGroups.length,
      itemBuilder: (context, index) {
        final group = filteredGroups[index];
        return _buildGroupCard(group);
      },
    );
  }

  Widget _buildRequestsTab() {
    return _buildEmptyState(
      icon: Icons.notifications_none,
      title: 'No pending requests',
      subtitle: 'You\'re all caught up!',
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 24),
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendCard(Friendship friend) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child:
                  friend.friendAvatar != null
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.network(
                          friend.friendAvatar!,
                          fit: BoxFit.cover,
                        ),
                      )
                      : Icon(
                        Icons.person_rounded,
                        size: 30,
                        color: AppTheme.primaryColor,
                      ),
            ),

            const SizedBox(width: 16),

            // Friend Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    friend.friendDisplayName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '@${friend.friendUsername}',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Online',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Action Buttons
            Column(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.message_rounded,
                    color: AppTheme.primaryColor,
                  ),
                  onPressed: () => _openChat(friend),
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                  ),
                ),
                const SizedBox(height: 8),
                IconButton(
                  icon: Icon(Icons.more_vert_rounded, color: Colors.grey[600]),
                  onPressed: () => _showFriendOptions(friend),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[100],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupCard(Group group) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Group Avatar
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child:
                  group.avatarUrl != null
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.network(
                          group.avatarUrl!,
                          fit: BoxFit.cover,
                        ),
                      )
                      : Icon(
                        Icons.group_rounded,
                        size: 30,
                        color: AppTheme.secondaryColor,
                      ),
            ),

            const SizedBox(width: 16),

            // Group Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        group.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (group.isPrivate) ...[
                        const SizedBox(width: 8),
                        Icon(
                          Icons.lock_rounded,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                      ],
                    ],
                  ),
                  Text(
                    group.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.people_rounded,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${group.memberIds.length} members',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      if (group.adminIds.contains('current_user')) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Admin',
                            style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            // Action Buttons
            Column(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.chat_rounded,
                    color: AppTheme.secondaryColor,
                  ),
                  onPressed: () => _openGroupChat(group),
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.secondaryColor.withOpacity(0.1),
                  ),
                ),
                const SizedBox(height: 8),
                IconButton(
                  icon: Icon(Icons.more_vert_rounded, color: Colors.grey[600]),
                  onPressed: () => _showGroupOptions(group),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[100],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFriendDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Add Friend'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Username or Email',
                    hintText: 'Enter friend\'s username or email',
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Or scan a friend\'s QR code',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement add friend logic
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Friend request sent!')),
                  );
                },
                child: const Text('Send Request'),
              ),
            ],
          ),
    );
  }

  void _showCreateGroupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Create New Group'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Group Name',
                    hintText: 'Enter group name',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'What\'s this group about?',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Checkbox(value: false, onChanged: (value) {}),
                    const Text('Private Group'),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement create group logic
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Group created!')),
                  );
                },
                child: const Text('Create'),
              ),
            ],
          ),
    );
  }

  void _showQuickActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                const SizedBox(height: 24),
                const Text(
                  'Quick Actions',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _buildQuickActionTile(
                        icon: Icons.person_add_rounded,
                        title: 'Add Friend',
                        subtitle: 'Connect with new people',
                        onTap: () {
                          Navigator.pop(context);
                          _showAddFriendDialog(context);
                        },
                      ),
                      _buildQuickActionTile(
                        icon: Icons.group_add_rounded,
                        title: 'Create Group',
                        subtitle: 'Start a group chat',
                        onTap: () {
                          Navigator.pop(context);
                          _showCreateGroupDialog(context);
                        },
                      ),
                      _buildQuickActionTile(
                        icon: Icons.qr_code_scanner_rounded,
                        title: 'Scan QR Code',
                        subtitle: 'Add friends quickly',
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: Implement QR scanner
                        },
                      ),
                      _buildQuickActionTile(
                        icon: Icons.share_rounded,
                        title: 'Share Profile',
                        subtitle: 'Let friends find you',
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: Implement share profile
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
    );
  }

  Widget _buildQuickActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppTheme.primaryColor),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: onTap,
    );
  }

  void _openChat(Friendship friend) {
    // TODO: Navigate to individual chat
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening chat with ${friend.friendDisplayName}')),
    );
  }

  void _openGroupChat(Group group) {
    // TODO: Navigate to group chat
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening group chat: ${group.name}')),
    );
  }

  void _showFriendOptions(Friendship friend) {
    showModalBottomSheet(
      context: context,
      builder:
          (context) => Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('View Profile'),
                  onTap: () {
                    Navigator.pop(context);
                    _showFriendProfile(friend);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.message),
                  title: const Text('Send Message'),
                  onTap: () {
                    Navigator.pop(context);
                    _openChat(friend);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.group_add),
                  title: const Text('Add to Group'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Show group selection
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.block, color: Colors.red),
                  title: const Text(
                    'Block User',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Implement block user
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person_remove, color: Colors.red),
                  title: const Text(
                    'Remove Friend',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Implement remove friend
                  },
                ),
              ],
            ),
          ),
    );
  }

  void _showGroupOptions(Group group) {
    showModalBottomSheet(
      context: context,
      builder:
          (context) => Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('Group Info'),
                  onTap: () {
                    Navigator.pop(context);
                    _showGroupProfile(group);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.chat),
                  title: const Text('Open Chat'),
                  onTap: () {
                    Navigator.pop(context);
                    _openGroupChat(group);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person_add),
                  title: const Text('Add Members'),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Show member selection
                  },
                ),
                if (group.adminIds.contains('current_user'))
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text('Group Settings'),
                    onTap: () {
                      Navigator.pop(context);
                      // TODO: Show group settings
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.exit_to_app, color: Colors.red),
                  title: const Text(
                    'Leave Group',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Implement leave group
                  },
                ),
              ],
            ),
          ),
    );
  }

  void _showFriendProfile(Friendship friend) {
    // TODO: Navigate to friend profile
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Viewing ${friend.friendDisplayName}\'s profile')),
    );
  }

  void _showGroupProfile(Group group) {
    // TODO: Navigate to group profile
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Viewing ${group.name} group info')));
  }
}
