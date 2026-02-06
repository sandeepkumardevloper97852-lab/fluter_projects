import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_new_project_indivitual/Models/CartItem.dart';

class DatabaseHelper {
  static const String _cartKey = 'shopping_cart';

  static Future<void> saveCart(List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = items.map((item) => item.toJson()).toList();
    await prefs.setString(_cartKey, jsonEncode(cartJson));
  }

  static Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString(_cartKey);

    if (cartString == null) return [];

    final List<dynamic> cartJson = jsonDecode(cartString);
    return cartJson.map((item) => CartItem.fromJson(item)).toList();
  }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
}
