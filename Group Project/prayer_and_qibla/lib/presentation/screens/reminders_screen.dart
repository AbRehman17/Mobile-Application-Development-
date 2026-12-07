import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/reminder.dart';
import '../../data/reminders_provider.dart';

class RemindersScreen extends ConsumerStatefulWidget {
  const RemindersScreen({super.key});
  @override
  ConsumerState<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends ConsumerState<RemindersScreen> {
  final _search = TextEditingController();
  String _query = '';

  // Ids swiped away but not yet gone from the database. Hiding them at once
  // keeps Dismissible happy (a dismissed row must leave the tree immediately).
  final Set<int> _pendingDelete = {};

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  // SWIPE DELETE + UNDO (now on the real database)
  void _delete(Reminder r) {
    final repo = ref.read(remindersRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _pendingDelete.add(r.id));
    repo.remove(r.id);

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('${r.name} deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () async {
              await repo.restore(r);
              if (mounted) setState(() => _pendingDelete.remove(r.id));
            },
          ),
        ),
      );
  }

  Widget _row(Reminder r, double s, Pal p) {
    final on = r.enabled;

    final card = GestureDetector(
      onTap: () => context.push('/edit-reminder/${r.id}'), // OPEN by id
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12 * s),
        decoration: BoxDecoration(
          color: on ? p.card : p.cardOff,
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: p.pale, width: 1.5 * s),
        ),
        child: Row(
          children: [
            Container(
              width: 12 * s,
              height: 12 * s,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? gold : p.pale,
                border: Border.all(
                  color: on ? p.goldDark : p.text,
                  width: 1.2 * s,
                ),
              ),
            ),
            SizedBox(width: 11 * s),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.name,
                    style: TextStyle(
                      color: p.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 9.5 * s,
                    ),
                  ),
                  SizedBox(height: 2 * s),
                  Text(
                    r.timingText,
                    style: TextStyle(color: p.text, fontSize: 6.8 * s),
                  ),
                ],
              ),
            ),
            Transform.scale(
              scale: s * 0.75,
              child: Switch(
                value: on,
                activeThumbColor: Colors.white,
                activeTrackColor: p.accent,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: p.pale,
                trackOutlineColor: const WidgetStatePropertyAll(
                  Colors.transparent,
                ),
                // TOGGLE: written to the database
                onChanged: (_) =>
                    ref.read(remindersRepositoryProvider).toggle(r),
              ),
            ),
          ],
        ),
      ),
    );

    // The 5 prayer reminders cannot be deleted. Only the user's own can.
    if (!r.custom) return card;

    return Dismissible(
      key: ValueKey(r.id),
      direction: DismissDirection.endToStart, // swipe left
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: Gap.m),
        decoration: BoxDecoration(
          color: Colors.red.shade700,
          borderRadius: BorderRadius.circular(12 * s),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => _delete(r),
      child: card,
    );
  }

  @override
  Widget build(BuildContext context) {
    // AsyncValue: loading, error or data. Redraws when the database changes.
    final async = ref.watch(remindersProvider);
    final p = Pal.of(context);
    final barScale = MediaQuery.of(context).size.width.clamp(0.0, 430.0) / 215;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        toolbarHeight: 44 * barScale,
        titleSpacing: 15 * barScale,
        title: Text(
          'Reminders',
          style: TextStyle(
            fontSize: 14 * barScale,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Add reminder',
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/add-reminder'),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth;
          final cols = w > 900 ? 3 : (w > 600 ? 2 : 1);
          final cellWidth = (w - 2 * Gap.m - (cols - 1) * Gap.s) / cols;
          final s = (cellWidth / 195).clamp(0.9, 1.9).toDouble();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, Gap.s),
                child: TextField(
                  controller: _search,
                  onChanged: (v) => setState(() => _query = v),
                  style: TextStyle(color: p.text),
                  decoration: InputDecoration(
                    hintText: 'Search reminders',
                    hintStyle: TextStyle(color: p.text.withValues(alpha: 0.6)),
                    prefixIcon: Icon(Icons.search, color: p.text),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: Icon(Icons.clear, color: p.text),
                            onPressed: () {
                              _search.clear();
                              setState(() => _query = '');
                            },
                          ),
                    filled: true,
                    fillColor: p.card,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.m),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tap to edit. Swipe your own reminders left to delete.',
                    style: TextStyle(color: p.text, fontSize: 12),
                  ),
                ),
              ),
              Expanded(
                // The three states of real data: loading, error, data
                child: async.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Could not load: $e',
                          style: TextStyle(color: p.text),
                        ),
                        const SizedBox(height: Gap.s),
                        FilledButton(
                          onPressed: () => ref.invalidate(remindersProvider),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                  data: (all) {
                    final visible = all
                        .where((r) => !_pendingDelete.contains(r.id))
                        .toList();
                    final q = _query.trim().toLowerCase();
                    final shown = q.isEmpty
                        ? visible
                        : visible
                              .where((r) => r.name.toLowerCase().contains(q))
                              .toList();

                    if (visible.isEmpty) {
                      return Center(
                        child: Text(
                          'Nothing here yet. Tap + to add one.',
                          style: TextStyle(color: p.text),
                        ),
                      );
                    }
                    if (shown.isEmpty) {
                      return Center(
                        child: Text(
                          'No reminders match "$_query"',
                          style: TextStyle(color: p.text),
                        ),
                      );
                    }
                    return GridView.builder(
                      padding: const EdgeInsets.all(Gap.m),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        mainAxisSpacing: Gap.s,
                        crossAxisSpacing: Gap.s,
                        mainAxisExtent: 40 * s,
                      ),
                      itemCount: shown.length,
                      itemBuilder: (context, i) => _row(shown[i], s, p),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
