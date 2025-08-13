import 'package:flutter/material.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.groups, size: 64),
            SizedBox(height: 12),
            Text('My Groups', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
