import 'package:flutter/material.dart';
import 'package:flutter_new_project_indivitual/Models/CartItem.dart';
import 'package:flutter_new_project_indivitual/Models/Product.dart';
import 'package:flutter_new_project_indivitual/Services/DatabaseHelper.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

  Future<void> loadCart() async {
    _items = await DatabaseHelper.loadCart();
    notifyListeners();
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }

    await DatabaseHelper.saveCart(_items);
    notifyListeners();
  }

  Future<void> removeFromCart(int productId) async {
    _items.removeWhere((item) => item.product.id == productId);
    await DatabaseHelper.saveCart(_items);
    notifyListeners();
  }

  Future<void> incrementQuantity(int productId) async {
    final item = _items.firstWhere((item) => item.product.id == productId);
    item.quantity++;
    await DatabaseHelper.saveCart(_items);
    notifyListeners();
  }

  Future<void> decrementQuantity(int productId) async {
    final item = _items.firstWhere((item) => item.product.id == productId);
    if (item.quantity > 1) {
      item.quantity--;
      await DatabaseHelper.saveCart(_items);
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    _items.clear();
    await DatabaseHelper.clearCart();
    notifyListeners();
  }
}
