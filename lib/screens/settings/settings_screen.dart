import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationSharing = false;
  bool _profilePublic = true;
  bool _darkMode = false;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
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
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Profile Section
            _buildSectionHeader('Profile & Account'),
            _buildProfileCard(),
            const SizedBox(height: 24),

            // Notifications Section
            _buildSectionHeader('Notifications'),
            _buildNotificationSettings(),
            const SizedBox(height: 24),

            // Privacy Section
            _buildSectionHeader('Privacy & Security'),
            _buildPrivacySettings(),
            const SizedBox(height: 24),

            // App Settings Section
            _buildSectionHeader('App Settings'),
            _buildAppSettings(),
            const SizedBox(height: 24),

            // Support Section
            _buildSectionHeader('Support & About'),
            _buildSupportSection(),
            const SizedBox(height: 24),

            // Account Actions
            _buildSectionHeader('Account Actions'),
            _buildAccountActions(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppTheme.primaryColor.withOpacity(0.2),
              child: const Icon(
                Icons.person,
                size: 35,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'John Doe',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '@johndoe',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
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
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Level 5',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '250 XP',
                          style: TextStyle(
                            color: AppTheme.secondaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _editProfile(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Push Notifications'),
            subtitle: const Text(
              'Receive notifications for events and updates',
            ),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            secondary: const Icon(Icons.notifications),
          ),
          if (_notificationsEnabled) ...[
            const Divider(),
            ListTile(
              title: const Text('Event Reminders'),
              subtitle: const Text('Get reminded before hangouts'),
              trailing: Switch(value: true, onChanged: (value) {}),
              leading: const Icon(Icons.event),
            ),
            ListTile(
              title: const Text('Friend Requests'),
              subtitle: const Text('New friend requests and acceptances'),
              trailing: Switch(value: true, onChanged: (value) {}),
              leading: const Icon(Icons.person_add),
            ),
            ListTile(
              title: const Text('Group Updates'),
              subtitle: const Text('New messages and group activities'),
              trailing: Switch(value: true, onChanged: (value) {}),
              leading: const Icon(Icons.group),
            ),
            ListTile(
              title: const Text('XP & Achievements'),
              subtitle: const Text('Level ups and new badges'),
              trailing: Switch(value: true, onChanged: (value) {}),
              leading: const Icon(Icons.emoji_events),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPrivacySettings() {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Public Profile'),
            subtitle: const Text('Allow others to find your profile'),
            value: _profilePublic,
            onChanged: (value) {
              setState(() {
                _profilePublic = value;
              });
            },
            secondary: const Icon(Icons.public),
          ),
          SwitchListTile(
            title: const Text('Location Sharing'),
            subtitle: const Text('Share your location with friends'),
            value: _locationSharing,
            onChanged: (value) {
              setState(() {
                _locationSharing = value;
              });
            },
            secondary: const Icon(Icons.location_on),
          ),
          ListTile(
            title: const Text('Who can see my events'),
            subtitle: const Text('Friends only'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.visibility),
            onTap: () => _showPrivacyOptions(),
          ),
          ListTile(
            title: const Text('Blocked Users'),
            subtitle: const Text('Manage blocked accounts'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.block),
            onTap: () => _showBlockedUsers(),
          ),
        ],
      ),
    );
  }

  Widget _buildAppSettings() {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Use dark theme'),
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
            },
            secondary: const Icon(Icons.dark_mode),
          ),
          ListTile(
            title: const Text('Language'),
            subtitle: Text(_language),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.language),
            onTap: () => _showLanguageOptions(),
          ),
          ListTile(
            title: const Text('Data Usage'),
            subtitle: const Text('Manage app data and cache'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.storage),
            onTap: () => _showDataUsage(),
          ),
          ListTile(
            title: const Text('Accessibility'),
            subtitle: const Text('Font size, contrast, and more'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.accessibility),
            onTap: () => _showAccessibility(),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('Help Center'),
            subtitle: const Text('Find answers to common questions'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.help),
            onTap: () => _openHelpCenter(),
          ),
          ListTile(
            title: const Text('Contact Support'),
            subtitle: const Text('Get help from our team'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.support_agent),
            onTap: () => _contactSupport(),
          ),
          ListTile(
            title: const Text('Report a Bug'),
            subtitle: const Text('Help us improve the app'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.bug_report),
            onTap: () => _reportBug(),
          ),
          ListTile(
            title: const Text('About Hangify'),
            subtitle: const Text('Version 1.0.0'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.info),
            onTap: () => _showAbout(),
          ),
          ListTile(
            title: const Text('Terms of Service'),
            subtitle: const Text('Read our terms and conditions'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.description),
            onTap: () => _showTerms(),
          ),
          ListTile(
            title: const Text('Privacy Policy'),
            subtitle: const Text('How we handle your data'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.privacy_tip),
            onTap: () => _showPrivacyPolicy(),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountActions() {
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('Export Data'),
            subtitle: const Text('Download your data'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.download),
            onTap: () => _exportData(),
          ),
          ListTile(
            title: const Text('Change Password'),
            subtitle: const Text('Update your account password'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.lock),
            onTap: () => _changePassword(),
          ),
          ListTile(
            title: const Text('Delete Account'),
            subtitle: const Text('Permanently remove your account'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            onTap: () => _deleteAccount(),
          ),
          ListTile(
            title: const Text('Sign Out'),
            subtitle: const Text('Sign out of your account'),
            trailing: const Icon(Icons.chevron_right),
            leading: const Icon(Icons.logout),
            onTap: () => _signOut(),
          ),
        ],
      ),
    );
  }

  // Action methods
  void _editProfile() {
    // TODO: Navigate to edit profile screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit Profile - Coming Soon!')),
    );
  }

  void _showPrivacyOptions() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Event Privacy'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  title: const Text('Public'),
                  subtitle: const Text('Anyone can see your events'),
                  value: 'public',
                  groupValue: 'friends',
                  onChanged: (value) {},
                ),
                RadioListTile<String>(
                  title: const Text('Friends Only'),
                  subtitle: const Text('Only friends can see your events'),
                  value: 'friends',
                  groupValue: 'friends',
                  onChanged: (value) {},
                ),
                RadioListTile<String>(
                  title: const Text('Private'),
                  subtitle: const Text('Only you can see your events'),
                  value: 'private',
                  groupValue: 'friends',
                  onChanged: (value) {},
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Save'),
              ),
            ],
          ),
    );
  }

  void _showBlockedUsers() {
    // TODO: Show blocked users screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Blocked Users - Coming Soon!')),
    );
  }

  void _showLanguageOptions() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Select Language'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  title: const Text('English'),
                  value: 'English',
                  groupValue: _language,
                  onChanged: (value) {
                    setState(() {
                      _language = value!;
                    });
                    Navigator.pop(context);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Spanish'),
                  value: 'Spanish',
                  groupValue: _language,
                  onChanged: (value) {
                    setState(() {
                      _language = value!;
                    });
                    Navigator.pop(context);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('French'),
                  value: 'French',
                  groupValue: _language,
                  onChanged: (value) {
                    setState(() {
                      _language = value!;
                    });
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
    );
  }

  void _showDataUsage() {
    // TODO: Show data usage screen
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Data Usage - Coming Soon!')));
  }

  void _showAccessibility() {
    // TODO: Show accessibility screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Accessibility - Coming Soon!')),
    );
  }

  void _openHelpCenter() {
    // TODO: Open help center
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Help Center - Coming Soon!')));
  }

  void _contactSupport() {
    // TODO: Contact support
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact Support - Coming Soon!')),
    );
  }

  void _reportBug() {
    // TODO: Report bug
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Report Bug - Coming Soon!')));
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Hangify',
      applicationVersion: '1.0.0',
      applicationIcon: Icon(
        Icons.celebration,
        size: 48,
        color: AppTheme.primaryColor,
      ),
      children: const [
        Text(
          'Hangify is a social hangout planning app that helps you plan, organize, and enjoy amazing experiences with friends.',
        ),
        SizedBox(height: 16),
        Text(
          'Features include:\n• Smart event planning\n• XP and gamification\n• Group management\n• Friend connections\n• And much more!',
        ),
      ],
    );
  }

  void _showTerms() {
    // TODO: Show terms of service
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Terms of Service - Coming Soon!')),
    );
  }

  void _showPrivacyPolicy() {
    // TODO: Show privacy policy
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Privacy Policy - Coming Soon!')),
    );
  }

  void _exportData() {
    // TODO: Export user data
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Export Data - Coming Soon!')));
  }

  void _changePassword() {
    // TODO: Change password
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change Password - Coming Soon!')),
    );
  }

  void _deleteAccount() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Account'),
            content: const Text(
              'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // TODO: Implement account deletion
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Account Deletion - Coming Soon!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
    );
  }

  void _signOut() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Sign Out'),
            content: const Text('Are you sure you want to sign out?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // TODO: Implement sign out
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sign Out - Coming Soon!')),
                  );
                },
                child: const Text('Sign Out'),
              ),
            ],
          ),
    );
  }
}
