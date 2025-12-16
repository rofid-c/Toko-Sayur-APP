import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/product_model.dart';

class OrderService {
  final SupabaseClient _client = Supabase.instance.client;

  // Method to place the order, now accepts cart items as a parameter
  Future<void> placeOrder({
    required String userId,
    required double totalPrice,
    required String shippingAddress,
    required String paymentMethod,
    required List<ProductModel> cartItems, // DIUBAH
  }) async {
    try {
      // 1. Create a new order in the 'orders' table
      final orderId = await _createOrder(userId, totalPrice, shippingAddress);

      // 2. Add items to the 'order_items' table using the passed cartItems
      await _addOrderItems(orderId, cartItems);

      // 3. Create a transaction record in the 'transactions' table
      await _createTransaction(orderId, userId, totalPrice, paymentMethod);

      // 4. Cart clearing is now handled in the UI (CheckoutPage)

    } catch (e) {
      // Handle potential errors
      print('Error placing order: $e');
      rethrow; // Rethrow the error to be handled by the UI
    }
  }

  // Private method to create an entry in the 'orders' table
  Future<String> _createOrder(String userId, double totalPrice, String shippingAddress) async {
    final response = await _client.from('orders').insert({
      'user_id': userId,
      'total_price': totalPrice,
      'shipping_address': shippingAddress,
      'status': 'Processing', // Default status
    }).select('id').single();
    
    return response['id'].toString();
  }

  // Private method to add items to the 'order_items' table
  Future<void> _addOrderItems(String orderId, List<ProductModel> items) async {
    // Perlu penyesuaian di product_id karena id bundle dibuat unik secara lokal
    final List<Map<String, dynamic>> orderItems = items.map((item) => {
      'order_id': orderId,
      // Jika item adalah bundle, kita mungkin perlu menyimpan informasi berbeda
      // Untuk sekarang, kita asumsikan `item.id` sudah benar atau bisa diterima oleh database
      'product_id': item.id.contains('bundle_') ? null : item.id, 
      'bundle_name': item.id.contains('bundle_') ? item.name : null, // Contoh menyimpan nama bundle
      'quantity': item.quantity,
      'price_at_purchase': item.price,
    }).toList();

    await _client.from('order_items').insert(orderItems);
  }

  // Private method to create an entry in the 'transactions' table
  Future<void> _createTransaction(String orderId, String userId, double amount, String paymentMethod) async {
    await _client.from('transactions').insert({
      'order_id': orderId,
      'user_id': userId,
      'amount': amount,
      'payment_method': paymentMethod,
      'status': 'Completed',
    });
  }
}
