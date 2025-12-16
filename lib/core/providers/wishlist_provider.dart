
import 'package:flutter/material.dart';
import 'package:grocery/core/models/product_model.dart';
import 'package:grocery/core/services/product_service.dart';

class WishlistProvider with ChangeNotifier {
  final ProductService _productService = ProductService();

  List<ProductModel> _wishlistItems = [];
  List<ProductModel> get wishlistItems => _wishlistItems;

  // Menggunakan Set<String> untuk pencarian ID yang lebih efisien
  Set<String> _wishlistProductIds = {};

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  WishlistProvider() {
    fetchWishlistItems();
  }

  Future<void> fetchWishlistItems() async {
    _isLoading = true;
    notifyListeners();

    _wishlistItems = await _productService.getSavedItems();
    // Sinkronisasikan Set dengan data yang baru diambil
    _wishlistProductIds = _wishlistItems.map((item) => item.id).toSet();

    _isLoading = false;
    notifyListeners();
  }

  // Cek apakah produk ada di wishlist
  bool isExist(ProductModel product) {
    return _wishlistProductIds.contains(product.id);
  }

  // Menambah atau menghapus dari wishlist
  Future<void> toggleWishlist(ProductModel product) async {
    final isExisting = isExist(product);

    if (isExisting) {
      // Hapus dari state lokal terlebih dahulu untuk UI yang responsif
      _wishlistItems.removeWhere((item) => item.id == product.id);
      _wishlistProductIds.remove(product.id);
      notifyListeners();

      try {
        // Kirim perubahan ke Supabase
        await _productService.removeFromSavedItems(product.id);
      } catch (e) {
        // Jika gagal, kembalikan ke state semula dan tampilkan error
        _wishlistItems.add(product);
        _wishlistProductIds.add(product.id);
        notifyListeners();
        print("Error removing from wishlist: $e");
        // Opsional: tampilkan snackbar error kepada pengguna
      }
    } else {
      // Tambahkan ke state lokal
      _wishlistItems.add(product);
      _wishlistProductIds.add(product.id);
      notifyListeners();

      try {
        // Kirim perubahan ke Supabase
        await _productService.addToSavedItems(product.id);
      } catch (e) {
        // Jika gagal, kembalikan ke state semula dan tampilkan error
        _wishlistItems.removeWhere((item) => item.id == product.id);
        _wishlistProductIds.remove(product.id);
        notifyListeners();
        print("Error adding to wishlist: $e");
        // Opsional: tampilkan snackbar error kepada pengguna
      }
    }
  }
}
