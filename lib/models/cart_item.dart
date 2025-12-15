import 'package:flutter_store/models/product.dart';

class CartItem {
  final Product product;
  final int amount;

  const CartItem({required this.product, required this.amount});

  Map<String, dynamic> toJson() => {...product.toJson(), 'amount': amount};

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(product: Product.fromJson(json), amount: json['amount']);
  }
}
