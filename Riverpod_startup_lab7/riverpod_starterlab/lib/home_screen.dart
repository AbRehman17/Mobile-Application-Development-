import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data.dart';
import 'detail_screen.dart';
import 'cart_badge.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Bites'),
        actions: [
          // TODO block 4: replace this fixed 0 with the real cart count
          const CartBadge(),
          const SizedBox(width: 16),
        ],
      ),
      body: ListView(
        children: [
          for (final dish in dishes)
            ListTile(
              title: Text(dish.name),
              trailing: Text('Rs ${dish.price}'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(dish: dish),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
