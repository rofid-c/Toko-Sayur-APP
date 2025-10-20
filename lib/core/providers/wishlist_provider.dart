
import 'package:flutter/material.dart';
import 'package:grocery/core/models/dummy_product_model.dart';

class WishlistProvider with ChangeNotifier {
  final List<ProductModel> _wishlist = [];

  List<ProductModel> get wishlist => _wishlist;

  void addProduct(ProductModel product) {
    _wishlist.add(product);
    notifyListeners();
  }

  void removeProduct(ProductModel product) {
    _wishlist.removeWhere((p) => p.name == product.name);
    notifyListeners();
  }

  bool isExist(ProductModel product) {
    return _wishlist.any((p) => p.name == product.name);
  }

  void toggleWishlist(ProductModel product) {
    if (isExist(product)) {
      removeProduct(product);
    } else {
      addProduct(product);
    }
  }
}
