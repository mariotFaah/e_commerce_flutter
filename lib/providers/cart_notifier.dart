import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/product.dart';

class CartNotifier extends StateNotifier<List<CartLine>> {
  CartNotifier() : super(const []);

  void add(Product product) {
    final index = state.indexWhere((line) => line.product.id == product.id);
    if (index == -1) {
      state = [...state, CartLine(product: product, quantity: 1)];
      return;
    }
    final updated = [...state];
    updated[index] =
        updated[index].copyWith(quantity: updated[index].quantity + 1);
    state = updated;
  }

  void decrease(Product product) {
    final index = state.indexWhere((line) => line.product.id == product.id);
    if (index == -1) return;
    if (state[index].quantity == 1) {
      remove(product);
      return;
    }
    final updated = [...state];
    updated[index] = state[index].copyWith(quantity: state[index].quantity - 1);
    state = updated;
  }

  void remove(Product product) =>
      state = state.where((line) => line.product.id != product.id).toList();

  int get itemCount => state.fold(0, (sum, line) => sum + line.quantity);
  double get subtotal => state.fold(0, (sum, line) => sum + line.total);
}
