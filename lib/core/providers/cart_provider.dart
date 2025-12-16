import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

// Fungsi private untuk parsing berat, dipindahkan ke sini agar terpusat
double? _parseWeight(String weight, String name) {
  final weightStr = weight.toLowerCase().replaceAll(',', '.');
  final nameStr = name.toLowerCase().replaceAll(',', '.');
  final numericRegex = RegExp(r'(\d*\.?\d+)');

  Match? match = numericRegex.firstMatch(weightStr);

  if (match == null || match.group(1) == null) {
    match = numericRegex.firstMatch(nameStr);
  }

  if (match != null && match.group(1) != null) {
    final double value = double.parse(match.group(1)!);
    if (weightStr.contains('gm') ||
        weightStr.contains('gram') ||
        nameStr.contains('gm') ||
        nameStr.contains('gram')) {
      return value / 1000; // Konversi ke KG
    }
    return value;
  }

  return null;
}

class CartProvider with ChangeNotifier {
  final List<ProductModel> _items = [];

  List<ProductModel> get items => _items;

  // Getter untuk total harga
  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  // Getter untuk jumlah total item (bukan jenis item)
  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Getter untuk total berat
  double get totalWeightKg {
    return _items.fold(0.0, (sum, item) {
      final weight = _parseWeight(item.weight, item.name) ?? 0.0;
      return sum + (weight * item.quantity);
    });
  }

  // Menambah item ke keranjang
  void addItem(ProductModel product) {
    // Cek apakah produk (atau bundle) sudah ada di keranjang
    final existingIndex = _items.indexWhere((item) => item.id == product.id);

    if (existingIndex != -1) {
      // Jika sudah ada, cukup tingkatkan kuantitasnya
      _items[existingIndex].quantity++;
    } else {
      // Jika belum ada, tambahkan sebagai item baru
      // Kita buat salinan agar kuantitas di katalog tidak berubah
      _items.add(product.copyWith(quantity: 1));
    }
    notifyListeners(); // Beri tahu widget yang mendengarkan bahwa ada perubahan
  }

  // Menghapus item dari keranjang
  void removeItem(ProductModel product) {
    _items.removeWhere((item) => item.id == product.id);
    notifyListeners();
  }

  // Membersihkan semua item di keranjang
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
