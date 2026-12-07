import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/reminders_provider.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/primary_button.dart';

class AddReminderScreen extends ConsumerStatefulWidget {
  const AddReminderScreen({super.key});
  @override
  ConsumerState<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends ConsumerState<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  int _minutes = 10;
  static const _options = [0, 5, 10, 15];

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String? _validateName(String? v) {
    final name = (v ?? '').trim();
    if (name.isEmpty) return 'Please enter a name';
    if (name.length > 20) return 'Use 20 characters or fewer';
    // the current list comes from the database via the provider
    final current = ref.read(remindersProvider).value ?? [];
    final exists = current.any(
      (r) => r.name.toLowerCase() == name.toLowerCase(),
    );
    if (exists) return 'You already have this reminder';
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    try {
      // ADD: saved to the real database through the repository
      await ref
          .read(remindersRepositoryProvider)
          .add(_name.text.trim(), _minutes);
    } catch (e) {
      // Write failed: say so, and keep the form open
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save: $e')));
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved')));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    return Scaffold(
      backgroundColor: p.bg,
      appBar: appTopBar(context, 'Add reminder'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(Gap.m),
              children: [
                TextFormField(
                  controller: _name,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: 'Reminder name',
                    hintText: 'e.g. Tahajjud',
                    filled: true,
                    fillColor: p.card,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: _validateName,
                ),
                const SizedBox(height: Gap.l),
                Text(
                  'Remind me',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: Gap.s),
                Wrap(
                  spacing: Gap.s,
                  runSpacing: Gap.s,
                  children: [
                    for (final o in _options)
                      ChoiceChip(
                        label: Text(
                          o == 0 ? 'At prayer time' : '$o min before',
                          style: TextStyle(color: p.text),
                        ),
                        selected: _minutes == o,
                        showCheckmark: false,
                        backgroundColor: p.card,
                        selectedColor: p.selected,
                        side: BorderSide(
                          color: _minutes == o ? gold : Colors.black26,
                        ),
                        onSelected: (_) => setState(() => _minutes = o),
                      ),
                  ],
                ),
                const SizedBox(height: Gap.l),
                PrimaryButton(label: 'Save', onPressed: _save),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
