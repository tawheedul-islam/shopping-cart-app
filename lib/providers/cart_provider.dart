
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../data/product_data.dart';

class CartProvider extends ChangeNotifier {
  // Cart stores product ID and quantity
  final Map<int, int> _cart = {};

  // Search and category states
  String _searchQuery = '';
  String _selectedCategory = 'All';

  Map<int, int> get cart => Map.unmodifiable(_cart);

  String get searchQuery => _searchQuery;

  String get selectedCategory => _selectedCategory;

  // Available categories
  List<String> get categories {
    return [
      'All',
      ...products.map((p) => p.category).toSet(),
    ];
  }

  // Filter products
  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesSearch = product.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      final matchesCategory =
          _selectedCategory == 'All' ||
              product.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // Search
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Category filter
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Find product by ID
  Product getProductById(int id) {
    return products.firstWhere((product) => product.id == id);
  }

  // Total quantity
  int get totalItems {
    return _cart.values.fold(
      0,
          (sum, quantity) => sum + quantity,
    );
  }

  // Subtotal
  double get subtotal {
    double total = 0;

    _cart.forEach((id, quantity) {
      final product = getProductById(id);
      total += product.price * quantity;
    });

    return total;
  }

  // Discount: 10% if subtotal > 2000
  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }

  // Final total
  double get finalTotal {
    return subtotal - discount;
  }

  // Add product
  void addToCart(Product product) {
    if (_cart.containsKey(product.id)) {
      _cart[product.id] = _cart[product.id]! + 1;
    } else {
      _cart[product.id] = 1;
    }

    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(int productId) {
    if (_cart.containsKey(productId)) {
      _cart[productId] = _cart[productId]! + 1;
      notifyListeners();
    }
  }

  // Decrease quantity
  void decreaseQuantity(int productId) {
    if (!_cart.containsKey(productId)) return;

    if (_cart[productId]! > 1) {
      _cart[productId] = _cart[productId]! - 1;
    } else {
      _cart.remove(productId);
    }

    notifyListeners();
  }

  // Remove product
  void removeFromCart(int productId) {
    _cart.remove(productId);
    notifyListeners();
  }

  // Clear cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
