import 'package:flutter/material.dart';

class MyCalendarScreen extends StatelessWidget {
  const MyCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.calendar_month, size: 64),
            SizedBox(height: 12),
            Text('My Calendar', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
