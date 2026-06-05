import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final IconData icon; 

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'category': category,
    'iconCode': icon.codePoint, 
  };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    price: json['price'],
    category: json['category'],
    icon: IconData(json['iconCode'], fontFamily: 'MaterialIcons'), 
  );
}