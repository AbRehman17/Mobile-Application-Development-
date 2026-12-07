import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/reminders_provider.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/primary_button.dart';

class EditReminderScreen extends ConsumerStatefulWidget {
  const EditReminderScreen({super.key, required this.id});
  final int id;
  @override
  ConsumerState<EditReminderScreen> createState() => _EditReminderScreenState();
}

class _EditReminderScreenState extends ConsumerState<EditReminderScreen> {
  int? _minutes;
  bool? _vibrate;
  bool? _repeat;
  String? _sound;

  static const _options = [0, 5, 10, 15];
  static const _sounds = ['Adhan (short)', 'Adhan (full)', 'Soft beep'];

  Future<void> _pickSound() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (c) => SimpleDialog(
        title: const Text('Sound'),
        children: [
          for (final o in _sounds)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(c, o),
              child: Text(o),
            ),
        ],
      ),
    );
    if (choice != null && mounted) setState(() => _sound = choice);
  }

  Future<void> _confirmDelete(int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete this reminder?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      final repo = ref.read(remindersRepositoryProvider);
      context.pop(); // leave FIRST
      repo.remove(id); // remove SECOND
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final async = ref.watch(remindersProvider);

    // Still loading (or failed): show that, not "not found"
    if (!async.hasValue) {
      return Scaffold(
        backgroundColor: p.bg,
        appBar: appTopBar(context, 'Reminder'),
        body: Center(
          child: async.hasError
              ? Text(
                  'Could not load: ${async.error}',
                  style: TextStyle(color: p.text),
                )
              : const CircularProgressIndicator(),
        ),
      );
    }

    final r = async.value!.where((x) => x.id == widget.id).firstOrNull;

    if (r == null) {
      return Scaffold(
        backgroundColor: p.bg,
        appBar: appTopBar(context, 'Reminder'),
        body: Center(
          child: Text('Reminder not found', style: TextStyle(color: p.text)),
        ),
      );
    }

    _minutes ??= r.minutesBefore;
    _vibrate ??= r.vibrate;
    _repeat ??= r.repeatDaily;
    _sound ??= r.sound;

    final tile = BoxDecoration(
      color: p.card,
      borderRadius: BorderRadius.circular(12),
    );

    return Scaffold(
      backgroundColor: p.bg,
      appBar: appTopBar(
        context,
        '${r.name} reminder',
        actions: [
          if (r.custom)
            IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _confirmDelete(r.id),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              Text('Remind me', style: Theme.of(context).textTheme.titleMedium),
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
              const SizedBox(height: Gap.m),
              Container(
                decoration: tile,
                child: ListTile(
                  leading: const Icon(Icons.music_note),
                  title: const Text('Sound'),
                  subtitle: Text(_sound!),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _pickSound,
                ),
              ),
              const SizedBox(height: Gap.s),
              Container(
                decoration: tile,
                child: SwitchListTile(
                  title: const Text('Vibrate'),
                  value: _vibrate!,
                  onChanged: (v) => setState(() => _vibrate = v),
                ),
              ),
              const SizedBox(height: Gap.s),
              Container(
                decoration: tile,
                child: SwitchListTile(
                  title: const Text('Repeat every day'),
                  value: _repeat!,
                  onChanged: (v) => setState(() => _repeat = v),
                ),
              ),
              const SizedBox(height: Gap.l),
              PrimaryButton(
                label: 'Save',
                onPressed: () async {
                  try {
                    await ref
                        .read(remindersRepositoryProvider)
                        .update(
                          r.copyWith(
                            minutesBefore: _minutes,
                            vibrate: _vibrate,
                            repeatDaily: _repeat,
                            sound: _sound,
                          ),
                        );
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not save: $e')),
                    );
                    return;
                  }
                  if (!mounted) return;
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Saved')));
                  context.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
