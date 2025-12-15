import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_store/models/cart_item.dart';
import 'package:flutter_store/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('cart');

    if (raw != null) {
      final List decoded = jsonDecode(raw);
      state = decoded.map((e) => CartItem.fromJson(e)).toList();
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(state.map((e) => e.toJson()).toList());
    await prefs.setString('cart', encoded);
  }

  Future<void> addToCart(Product product, int amount) async {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            CartItem(
              product: state[i].product,
              amount: state[i].amount + amount,
            )
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(product: product, amount: amount)];
    }
    await _saveCart();
    // addtoCartLocal(product, amount);
  }

  Future<void> clearCart() async {
    state = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');
  }

  Future<void> decrease(Product product) async {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index == -1) return;
    final item = state[index];
    if (item.amount > 1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            CartItem(product: item.product, amount: item.amount - 1)
          else
            state[i],
      ];
    } else {
      state = state.where((item) => item.product.id != product.id).toList();
    }
    await _saveCart();
  }

  Future<void> increase(Product product) async {
    await addToCart(product, 1);
  }

  Future<void> remove(Product product) async {
    state = state.where((item) => item.product.id != product.id).toList();
    await _saveCart();
  }

  Future<void> pay(BuildContext context, WidgetRef ref) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Dialog(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Procesando pago...', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    await ref.read(cartProvider.notifier).clearCart();

    Navigator.of(context).pop();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Pago realizado con Exito')));

    Navigator.of(context).pop();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);

final cartItemsCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.amount);
});

final cartToTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0.0, (sum, item) => sum + item.product.price * item.amount);
});
