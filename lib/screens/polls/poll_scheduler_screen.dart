import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PollSchedulerScreen extends StatefulWidget {
  const PollSchedulerScreen({super.key});

  @override
  State<PollSchedulerScreen> createState() => _PollSchedulerScreenState();
}

class _PollSchedulerScreenState extends State<PollSchedulerScreen> {
  final _titleCtrl = TextEditingController();
  final List<TextEditingController> _optionCtrls = [
    TextEditingController(),
    TextEditingController(),
  ];
  String? _pollId;

  Future<void> _createPoll() async {
    final supa = Supabase.instance.client;
    final uid = supa.auth.currentUser?.id;
    if (uid == null) return;
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) return;

    final poll =
        await supa
            .from('polls')
            .insert({'title': title, 'creator_id': uid})
            .select('id')
            .single();
    final pid = poll['id'] as String;
    for (final c in _optionCtrls) {
      final label = c.text.trim();
      if (label.isNotEmpty) {
        await supa.from('poll_options').insert({
          'poll_id': pid,
          'label': label,
        });
      }
    }
    setState(() => _pollId = pid);
    _titleCtrl.clear();
    for (final c in _optionCtrls) c.clear();
  }

  Future<void> _vote(String optionId) async {
    final supa = Supabase.instance.client;
    final uid = supa.auth.currentUser?.id;
    final pid = _pollId;
    if (uid == null || pid == null) return;
    await supa.from('poll_votes').upsert({
      'poll_id': pid,
      'option_id': optionId,
      'user_id': uid,
    }, onConflict: 'poll_id,user_id');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final supa = Supabase.instance.client;
    final pid = _pollId;
    return Scaffold(
      appBar: AppBar(title: const Text('Poll Scheduler')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Create a Poll'),
          const SizedBox(height: 8),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Poll title'),
          ),
          const SizedBox(height: 8),
          ..._optionCtrls.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: c,
                decoration: const InputDecoration(labelText: 'Option'),
              ),
            ),
          ),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed:
                    () => setState(
                      () => _optionCtrls.add(TextEditingController()),
                    ),
                icon: const Icon(Icons.add),
                label: const Text('Add option'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _createPoll,
                child: const Text('Create'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (pid != null) ...[
            const Divider(),
            const Text('Vote'),
            const SizedBox(height: 8),
            FutureBuilder<List<dynamic>>(
              future: supa
                  .from('poll_options')
                  .select('id,label')
                  .eq('poll_id', pid as Object)
                  .order('sort_order'),
              builder: (context, snap) {
                final opts = (snap.data ?? []).cast<Map<String, dynamic>>();
                return Column(
                  children:
                      opts
                          .map(
                            (o) => Card(
                              child: ListTile(
                                title: Text(o['label'] as String),
                                trailing: ElevatedButton(
                                  onPressed: () => _vote(o['id'] as String),
                                  child: const Text('Vote'),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
