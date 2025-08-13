import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';
import 'package:hangify/models/location_tracking.dart';

class RadarMapScreen extends StatefulWidget {
  const RadarMapScreen({super.key});

  @override
  State<RadarMapScreen> createState() => _RadarMapScreenState();
}

class _RadarMapScreenState extends State<RadarMapScreen> {
  LocationPrivacyMode _currentPrivacyMode = LocationPrivacyMode.visible;
  bool _showFriends = true;
  bool _showGroups = true;
  bool _showHangoutSpots = true;

  // Mock location data
  final List<UserLocation> _friendLocations = [
    UserLocation(
      id: '1',
      userId: 'friend1',
      latitude: 37.7749,
      longitude: -122.4194,
      address: 'San Francisco, CA',
      privacyMode: LocationPrivacyMode.visible,
      updateType: LocationUpdateType.checkin,
      lastUpdated: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    UserLocation(
      id: '2',
      userId: 'friend2',
      latitude: 37.7849,
      longitude: -122.4094,
      address: 'San Francisco, CA',
      privacyMode: LocationPrivacyMode.visible,
      updateType: LocationUpdateType.live,
      lastUpdated: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
  ];

  final List<SuggestedHangoutSpot> _suggestedSpots = [
    SuggestedHangoutSpot(
      id: '1',
      name: 'Golden Gate Park',
      address: 'San Francisco, CA',
      latitude: 37.7694,
      longitude: -122.4862,
      category: 'park',
      rating: 4.8,
      reviewCount: 1250,
      nearbyFriendIds: ['friend1', 'friend2'],
      averageDistance: 2.5,
    ),
    SuggestedHangoutSpot(
      id: '2',
      name: 'Blue Bottle Coffee',
      address: 'San Francisco, CA',
      latitude: 37.7849,
      longitude: -122.4094,
      category: 'cafe',
      rating: 4.6,
      reviewCount: 890,
      nearbyFriendIds: ['friend2'],
      averageDistance: 0.8,
    ),
  ];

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

              // Privacy Mode Selector
              _buildPrivacySelector(),

              // Map Container
              Expanded(child: _buildMapContainer()),

              // Bottom Controls
              _buildBottomControls(),
            ],
          ),
        ),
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
                  "Where's Everyone?",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  'See who\'s nearby and find hangout spots',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.my_location_rounded),
            onPressed: () => _centerOnMyLocation(),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              shadowColor: Colors.black.withOpacity(0.1),
              elevation: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacySelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Privacy Mode',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildPrivacyModeButton(
                mode: LocationPrivacyMode.visible,
                icon: '👀',
                label: 'Visible',
                description: 'Everyone can see you',
              ),
              const SizedBox(width: 8),
              _buildPrivacyModeButton(
                mode: LocationPrivacyMode.ghost,
                icon: '👻',
                label: 'Ghost',
                description: 'Only close friends',
              ),
              const SizedBox(width: 8),
              _buildPrivacyModeButton(
                mode: LocationPrivacyMode.invisible,
                icon: '🕶️',
                label: 'Invisible',
                description: 'Hidden from all',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyModeButton({
    required LocationPrivacyMode mode,
    required String icon,
    required String label,
    required String description,
  }) {
    final isSelected = _currentPrivacyMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentPrivacyMode = mode;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(icon, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 10,
                  color: isSelected ? Colors.white70 : Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMapContainer() {
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Mock Map (replace with actual map implementation)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey[200],
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'Interactive Map',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Friends and hangout spots will appear here',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            // Friend Location Pins
            if (_showFriends) _buildFriendPins(),

            // Suggested Hangout Spots
            if (_showHangoutSpots) _buildHangoutSpotPins(),

            // Map Controls
            Positioned(top: 16, right: 16, child: _buildMapControls()),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendPins() {
    return Stack(
      children:
          _friendLocations.map((location) {
            return Positioned(
              left: _getRelativeX(location.longitude),
              top: _getRelativeY(location.latitude),
              child: _buildFriendPin(location),
            );
          }).toList(),
    );
  }

  Widget _buildFriendPin(UserLocation location) {
    return GestureDetector(
      onTap: () => _showFriendInfo(location),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.person, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildHangoutSpotPins() {
    return Stack(
      children:
          _suggestedSpots.map((spot) {
            return Positioned(
              left: _getRelativeX(spot.longitude),
              top: _getRelativeY(spot.latitude),
              child: _buildHangoutSpotPin(spot),
            );
          }).toList(),
    );
  }

  Widget _buildHangoutSpotPin(SuggestedHangoutSpot spot) {
    return GestureDetector(
      onTap: () => _showHangoutSpotInfo(spot),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.secondaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.secondaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.location_on, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildMapControls() {
    return Column(
      children: [
        IconButton(
          icon: Icon(
            _showFriends ? Icons.people : Icons.people_outline,
            color: _showFriends ? AppTheme.primaryColor : Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _showFriends = !_showFriends;
            });
          },
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            shadowColor: Colors.black.withOpacity(0.1),
            elevation: 4,
          ),
        ),
        const SizedBox(height: 8),
        IconButton(
          icon: Icon(
            _showHangoutSpots ? Icons.location_on : Icons.location_off,
            color: _showHangoutSpots ? AppTheme.secondaryColor : Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _showHangoutSpots = !_showHangoutSpots;
            });
          },
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            shadowColor: Colors.black.withOpacity(0.1),
            elevation: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _checkInLocation(),
              icon: const Icon(Icons.location_on),
              label: const Text('Check In'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _findNearbyFriends(),
              icon: const Icon(Icons.search),
              label: const Text('Find Friends'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods for positioning pins (mock implementation)
  double _getRelativeX(double longitude) {
    // Mock calculation - replace with actual map projection
    return (longitude + 122.5) * 100;
  }

  double _getRelativeY(double latitude) {
    // Mock calculation - replace with actual map projection
    return (37.8 - latitude) * 100;
  }

  void _centerOnMyLocation() {
    // TODO: Implement center on user location
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Centering on your location...'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _showFriendInfo(UserLocation location) {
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
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primaryColor,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  title: const Text('Friend Name'),
                  subtitle: Text(location.address ?? 'Unknown location'),
                  trailing: Text(
                    _formatTimeAgo(location.lastUpdated),
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
    );
  }

  void _showHangoutSpotInfo(SuggestedHangoutSpot spot) {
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
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.secondaryColor,
                    child: const Icon(Icons.location_on, color: Colors.white),
                  ),
                  title: Text(spot.name),
                  subtitle: Text(spot.address),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Text('${spot.rating}'),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Icon(Icons.people, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${spot.nearbyFriendIds.length} friends nearby',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () => _createHangoutAtSpot(spot),
                        child: const Text('Create Hangout'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
    );
  }

  void _checkInLocation() {
    // TODO: Implement location check-in
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Location checked in!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _findNearbyFriends() {
    // TODO: Implement find nearby friends
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Finding nearby friends...'),
        backgroundColor: AppTheme.secondaryColor,
      ),
    );
  }

  void _createHangoutAtSpot(SuggestedHangoutSpot spot) {
    // TODO: Navigate to create hangout screen
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Creating hangout at ${spot.name}...'),
        backgroundColor: AppTheme.secondaryColor,
      ),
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
}
