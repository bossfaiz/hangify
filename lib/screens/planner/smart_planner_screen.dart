import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SmartPlannerScreen extends StatefulWidget {
  const SmartPlannerScreen({super.key});

  @override
  State<SmartPlannerScreen> createState() => _SmartPlannerScreenState();
}

class _SmartPlannerScreenState extends State<SmartPlannerScreen> {
  bool _loading = false;
  List<Map<String, dynamic>> _slots = [];

  Future<void> _load() async {
    setState(() => _loading = true);
    final supa = Supabase.instance.client;
    final uid = supa.auth.currentUser?.id;
    if (uid == null) return;
    final res = await supa
        .from('user_availability')
        .select('day_of_week,start_time,end_time')
        .eq('user_id', uid)
        .order('day_of_week');
    setState(() {
      _slots = (res as List).cast<Map<String, dynamic>>();
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Planner')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_loading) const LinearProgressIndicator(),
          const SizedBox(height: 8),
          const Text('Your Availability'),
          const SizedBox(height: 8),
          ..._slots.map(
            (s) => ListTile(
              leading: const Icon(Icons.schedule),
              title: Text('Day ${s['day_of_week']}'),
              subtitle: Text('${s['start_time']} - ${s['end_time']}'),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _slots.isEmpty ? null : () => _showSuggestion(context),
            child: const Text('Suggest best time'),
          ),
        ],
      ),
    );
  }

  void _showSuggestion(BuildContext context) {
    // MVP: pick earliest slot
    final best = _slots.first;
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Suggested time'),
            content: Text(
              'Day ${best['day_of_week']} • ${best['start_time']} - ${best['end_time']}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }
}
