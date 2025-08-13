import 'package:flutter/material.dart';

class MemoriesScreen extends StatelessWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.collections, size: 64),
            SizedBox(height: 12),
            Text('Memories', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
