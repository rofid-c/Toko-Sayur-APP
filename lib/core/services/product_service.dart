import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product_model.dart';
import '../models/bundle_model.dart';
import '../models/category_model.dart';

class ProductService {
  final SupabaseClient _client = Supabase.instance.client;

  // --- HELPERS ---
  ProductModel _productFromMap(Map<String, dynamic> item) {
    final coverImage = item['cover_image_url'] as String? ?? '';
    return ProductModel(
      id: item['id'].toString(),
      name: item['name'] as String? ?? 'Produk Tidak Dikenal',
      weight: item['weight'] as String? ?? '',
      cover: coverImage,
      images: item['images'] != null
          ? List<String>.from(item['images'].map((e) => e as String))
          : [coverImage],
      price: (item['price'] as num? ?? 0).toDouble(),
      mainPrice: (item['main_price'] as num? ?? 0).toDouble(),
    );
  }

  BundleModel _bundleFromMap(Map<String, dynamic> item) {
    return BundleModel(
      name: item['name'] as String? ?? 'Paket Tidak Dikenal',
      cover: item['cover'] as String? ?? '',
      price: (item['price'] as num? ?? 0).toDouble(),
      mainPrice: (item['mainprice'] as num? ?? 0).toDouble(),

      // PERBAIKAN BESAR: items sekarang memetakan name saja
      itemNames: item['items'] != null
          ? List<String>.from(
              (item['items'] as List)
                  .map((i) => i is Map ? (i['name'] ?? '').toString() : i.toString()),
            )
          : [],

      weight: item['weight'] as String?,
      size: item['size'] as String?,
    );
  }

  CategoryModel _categoryFromMap(Map<String, dynamic> item) {
    return CategoryModel(
      name: item['name'] as String? ?? 'Kategori Tidak Dikenal',
      iconUrl: item['icon_url'] as String? ?? '',
    );
  }

  // --- FUNGSI PRODUK & KATEGORI ---
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _client.from('products').select();
      return response.map((item) => _productFromMap(item)).toList();
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  Future<List<BundleModel>> getBundles() async {
    try {
      final response = await _client.from('bundles').select();
      return response.map((item) => _bundleFromMap(item)).toList();
    } catch (e) {
      print('Error fetching bundles: $e');
      return [];
    }
  }

  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _client.from('categories').select();
      return response.map((item) => _categoryFromMap(item)).toList();
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  Future<List<ProductModel>> getProductsByCategory(String categoryName) async {
    try {
      final categoryResponse = await _client
          .from('categories')
          .select('id')
          .eq('name', categoryName)
          .maybeSingle();

      if (categoryResponse == null || categoryResponse.isEmpty) {
        return [];
      }

      final categoryId = categoryResponse['id'];

      final productsResponse =
          await _client.from('products').select().eq('category_id', categoryId);

      return productsResponse.map((item) => _productFromMap(item)).toList();
    } catch (e) {
      print('Error fetching products by category: $e');
      return [];
    }
  }

  // --- FUNGSI SAVE ITEMS (IMPLEMENTASI LENGKAP) ---
  Future<void> addToSavedItems(String productId) async {
    final userId = _client.auth.currentUser!.id;
    await _client.from('save_items').insert({
      'user_id': userId,
      'product_id': int.parse(productId),
    });
  }

  Future<void> removeFromSavedItems(String productId) async {
    final userId = _client.auth.currentUser!.id;
    await _client
        .from('save_items')
        .delete()
        .eq('user_id', userId)
        .eq('product_id', int.parse(productId));
  }

  Future<List<ProductModel>> getSavedItems() async {
    try {
      final userId = _client.auth.currentUser!.id;
      final response =
          await _client.from('save_items').select('products(*)').eq('user_id', userId);

      final List<ProductModel> savedProducts = [];

      for (var item in response) {
        final productData = item['products'];
        if (productData != null) {
          savedProducts.add(_productFromMap(productData));
        }
      }
      return savedProducts;
    } catch (e) {
      print('Error fetching saved items: $e');
      return [];
    }
  }

  // --- FUNGSI CART ITEMS (IMPLEMENTASI LENGKAP) ---
  Future<void> addToCart(String productId, {int quantity = 1}) async {
    try {
      final userId = _client.auth.currentUser!.id;

      final existingItem = await _client
          .from('cart_items')
          .select('id, quantity')
          .eq('user_id', userId)
          .eq('product_id', int.parse(productId))
          .maybeSingle();

      if (existingItem != null) {
        final newQuantity = (existingItem['quantity'] as int) + quantity;
        await _client
            .from('cart_items')
            .update({'quantity': newQuantity}).eq('id', existingItem['id']);
      } else {
        await _client.from('cart_items').insert({
          'user_id': userId,
          'product_id': int.parse(productId),
          'quantity': quantity,
        });
      }
    } catch (e) {
      print('Error adding to cart: $e');
      rethrow;
    }
  }

  Future<List<ProductModel>> getCartItems() async {
    try {
      final userId = _client.auth.currentUser!.id;

      final response = await _client
          .from('cart_items')
          .select('quantity, products(*)')
          .eq('user_id', userId);

      final List<ProductModel> cartProducts = [];

      for (var item in response) {
        final productData = item['products'];
        if (productData != null) {
          final product = _productFromMap(productData);
          final quantity = item['quantity'] as int;

          for (int i = 0; i < quantity; i++) {
            cartProducts.add(product);
          }
        }
      }

      return cartProducts;
    } catch (e) {
      print('Error fetching cart items: $e');
      return [];
    }
  }
}
