import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  void addToCart(Product product) {
    final existing = state.indexWhere((item) => item.product.id == product.id);
    if (existing >= 0) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == existing)
            state[i].copyWith(quantity: state[i].quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(product: product, quantity: 1)];
    }
  }

  void removeFromCart(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void incrementQty(int productId) {
    state = [
      for (final item in state)
        if (item.product.id == productId)
          item.copyWith(quantity: item.quantity + 1)
        else
          item,
    ];
  }

  void decrementQty(int productId) {
    final existing = state.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => throw StateError('Product not in cart'),
    );
    if (existing.quantity <= 1) {
      removeFromCart(productId);
    } else {
      state = [
        for (final item in state)
          if (item.product.id == productId)
            item.copyWith(quantity: item.quantity - 1)
          else
            item,
      ];
    }
  }

  void clearCart() {
    state = [];
  }

  double get total =>
      state.fold(0.0, (sum, item) => sum + item.lineTotal);
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});

final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0.0, (sum, item) => sum + item.lineTotal);
});
