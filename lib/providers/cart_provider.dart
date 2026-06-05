import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]) {
    _loadCart(); 
  }

  void addProduct(Product product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      final updatedState = [...state];
      final item = updatedState[existingIndex];
      updatedState[existingIndex] = item.copyWith(quantity: item.quantity + 1);
      state = updatedState;
    } else {
      state = [...state, CartItem(product: product)];
    }
    _saveCart();
  }

  void removeProduct(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
    _saveCart();
  }

  void decreaseQuantity(String productId) {
    final existingIndex = state.indexWhere((item) => item.product.id == productId);
    if (existingIndex >= 0) {
      final item = state[existingIndex];
      if (item.quantity > 1) {
        final updatedState = [...state];
        updatedState[existingIndex] = item.copyWith(quantity: item.quantity - 1);
        state = updatedState;
      } else {
        removeProduct(productId);
      }
      _saveCart();
    }
  }

  void clear() {
    state = [];
    _saveCart();
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(state.map((item) => item.toJson()).toList());
    await prefs.setString('cart_data', jsonString);
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString('cart_data');
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      state = jsonList.map((json) => CartItem.fromJson(json)).toList();
    }
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));
});

final cartCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});