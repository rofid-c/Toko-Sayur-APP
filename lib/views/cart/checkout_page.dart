import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/components/app_back_button.dart';
import '../../core/constants/app_defaults.dart';
import '../../core/providers/cart_provider.dart'; // DIUBAH
import '../../core/routes/app_routes.dart';
import '../../core/services/order_service.dart';
import 'components/checkout_address_selector.dart';
import 'components/checkout_payment_systems.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _selectedPaymentMethod = 0;
  bool _isLoading = false;

  Future<void> _placeOrder() async {
    // Mendapatkan CartProvider
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    setState(() {
      _isLoading = true;
    });

    try {
      final userId = Supabase.instance.client.auth.currentUser!.id;
      final cartItems = cartProvider.items; // Mengambil item dari provider

      if (cartItems.isEmpty) {
        throw Exception('Keranjang kosong');
      }

      final double totalPrice = cartProvider.totalPrice; // Mengambil total harga dari provider
      const shippingAddress = 'villa abang jago | 121345678, cibarusah, bekasi';
      final paymentMethod = _selectedPaymentMethod == 0 ? 'DANA' : 'COD';

      // Logika OrderService tetap sama, tetapi sekarang akan membersihkan keranjang dari provider
      await OrderService().placeOrder(
        userId: userId,
        totalPrice: totalPrice,
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        cartItems: cartItems, // Mengirim item keranjang ke service
      );

      // Membersihkan keranjang setelah pesanan berhasil
      cartProvider.clearCart();

      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.orderSuccessfull,
          (route) => false,
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AddressSelector(),
            PaymentSystem(
              onPaymentMethodChanged: (int newMethod) {
                setState(() {
                  _selectedPaymentMethod = newMethod;
                });
              },
            ),
            if (_selectedPaymentMethod == 0) 
              Padding(
                padding: const EdgeInsets.all(AppDefaults.padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nomor DANA',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '085727738428',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(
                                const ClipboardData(text: '085727738428'));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Nomor DANA disalin'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            PayNowButton(
              selectedPaymentMethod: _selectedPaymentMethod,
              onPressed: _placeOrder,
              isLoading: _isLoading,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// Widget PayNowButton tidak perlu diubah
class PayNowButton extends StatelessWidget {
  const PayNowButton({
    super.key,
    required this.selectedPaymentMethod,
    required this.onPressed,
    required this.isLoading,
  });

  final int selectedPaymentMethod;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final String buttonText =
        selectedPaymentMethod == 1 ? 'Place Order' : 'Confirm Payment';
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(AppDefaults.padding),
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : Text(buttonText),
        ),
      ),
    );
  }
}
