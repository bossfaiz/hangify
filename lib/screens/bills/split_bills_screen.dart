import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplitBillsScreen extends StatefulWidget {
  const SplitBillsScreen({super.key});

  @override
  State<SplitBillsScreen> createState() => _SplitBillsScreenState();
}

class _SplitBillsScreenState extends State<SplitBillsScreen> {
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final List<TextEditingController> _shareUserCtrls = [TextEditingController()];
  final List<TextEditingController> _shareAmountCtrls = [
    TextEditingController(),
  ];

  Future<void> _createBill() async {
    final supa = Supabase.instance.client;
    final uid = supa.auth.currentUser?.id;
    if (uid == null) return;
    final title = _titleCtrl.text.trim();
    final total =
        double.tryParse(
          _amountCtrl.text.trim() == '' ? '0' : _amountCtrl.text.trim(),
        ) ??
        0;
    if (title.isEmpty || total <= 0) return;

    final bill =
        await supa
            .from('bills')
            .insert({'creator_id': uid, 'title': title, 'total_amount': total})
            .select('id')
            .single();
    final bid = bill['id'] as String;

    for (int i = 0; i < _shareUserCtrls.length; i++) {
      final username = _shareUserCtrls[i].text.trim();
      final amt =
          double.tryParse(
            _shareAmountCtrls[i].text.trim() == ''
                ? '0'
                : _shareAmountCtrls[i].text.trim(),
          ) ??
          0;
      if (username.isEmpty || amt <= 0) continue;
      final u =
          await supa
              .from('users')
              .select('id')
              .eq('username', username)
              .maybeSingle();
      if (u != null) {
        await supa.from('bill_shares').insert({
          'bill_id': bid,
          'user_id': u['id'],
          'amount': amt,
        });
      }
    }

    _titleCtrl.clear();
    _amountCtrl.clear();
    for (final c in _shareUserCtrls) c.clear();
    for (final c in _shareAmountCtrls) c.clear();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Bill created')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Split & Bills')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Create Bill'),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: _amountCtrl,
            decoration: const InputDecoration(labelText: 'Total Amount'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 8),
          const Text('Shares (username + amount)'),
          ...List.generate(_shareUserCtrls.length, (i) {
            return Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _shareUserCtrls[i],
                    decoration: const InputDecoration(labelText: 'Username'),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 120,
                  child: TextField(
                    controller: _shareAmountCtrls[i],
                    decoration: const InputDecoration(labelText: 'Amount'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            );
          }),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    _shareUserCtrls.add(TextEditingController());
                    _shareAmountCtrls.add(TextEditingController());
                  });
                },
                icon: const Icon(Icons.add),
                label: const Text('Add share'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _createBill,
                child: const Text('Create'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
