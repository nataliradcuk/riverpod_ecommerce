import 'package:flutter/material.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

final productsProvider = Provider<List<Product>>((ref) {
  return const [
    Product(id: '1', name: 'iPhone 14', price: 999.99, category: 'Electronics', icon: Icons.smartphone),
    Product(id: '2', name: 'MacBook Pro', price: 1999.99, category: 'Electronics', icon: Icons.laptop_mac),
    Product(id: '3', name: 'Apple Watch', price: 399.99, category: 'Electronics', icon: Icons.watch),
    Product(id: '4', name: 'T-Shirt', price: 19.99, category: 'Clothing', icon: Icons.checkroom),
    Product(id: '5', name: 'Jeans', price: 49.99, category: 'Clothing', icon: Icons.accessibility_new),
    Product(id: '6', name: 'Dart Programming', price: 29.99, category: 'Books', icon: Icons.menu_book),
    Product(id: '7', name: 'Clean Architecture', price: 34.99, category: 'Books', icon: Icons.book),
  ];
});

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final filteredProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final category = ref.watch(selectedCategoryProvider);

  return products.where((product) {
    final matchesQuery = product.name.toLowerCase().contains(query);
    final matchesCategory = category == null || product.category == category;
    return matchesQuery && matchesCategory;
  }).toList();
});

final categoriesProvider = Provider<List<String>>((ref) {
  final products = ref.watch(productsProvider);
  return products.map((p) => p.category).toSet().toList();
});