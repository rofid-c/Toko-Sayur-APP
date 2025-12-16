import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/components/app_back_button.dart';
import '../../core/constants/app_defaults.dart';
import '../../core/providers/cart_provider.dart';
import '../../core/routes/app_routes.dart';
import 'components/items_totals_price.dart';
import 'components/single_cart_item_tile.dart';
import 'empty_cart_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({
    super.key,
    this.isHomePage = false,
  });

  final bool isHomePage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isHomePage
          ? null
          : AppBar(
              leading: const AppBackButton(),
              title: const Text('Keranjang Saya'),
            ),
      body: SafeArea(
        child: Consumer<CartProvider>(
          builder: (context, cart, child) {
            if (cart.items.isEmpty) {
              return const EmptyCartPage();
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    ...List.generate(
                      cart.items.length,
                      (index) => SingleCartItemTile(
                        product: cart.items[index],
                      ),
                    ),
                    const ItemTotalsAndPrice(),
                    SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.all(AppDefaults.padding),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.checkoutPage);
                          },
                          child: const Text('Checkout'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
