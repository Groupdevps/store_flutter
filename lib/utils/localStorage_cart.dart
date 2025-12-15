import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> addtoCartLocal(dynamic product, int amount) async {
  final prefs = await SharedPreferences.getInstance();
  final String? cartRaw = prefs.getString('cart');
  List<dynamic> cart = cartRaw != null ? jsonDecode(cartRaw) : [];

  final index = cart.indexWhere((item) => item['id'] == product.id);
  if (index >= 0) {
    cart[index]['amount'] += amount;
  } else {
    cart.add({...product.toJson(), 'amount': amount});
  }

  await prefs.setString('cart', jsonEncode(cart));
}
