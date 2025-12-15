import 'dart:ffi';

import 'package:flutter/material.dart';

class Product {
  final String id;
  final String title;
  final double price;
  final String img;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.img,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'img': img,
  };

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      img: json['img'],
    );
  }
}
