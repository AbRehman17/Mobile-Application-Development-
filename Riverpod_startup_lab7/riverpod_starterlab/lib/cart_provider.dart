import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data.dart';

class CartNotifier extends Notifier<List<Dish>> {
  @override
  List<Dish> build() {
    return [];
  }

  void add(Dish dish) {
    state = [...state, dish];
  }
  // void add(Dish dish) {
  //   state.add(dish);
  // }

  void clear() {
    state = [];
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<Dish>>(
  CartNotifier.new,
);
