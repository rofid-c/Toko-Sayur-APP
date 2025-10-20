import 'package:flutter/material.dart';
import 'package:grocery/core/data/cart_data.dart';

import '../../core/components/app_back_button.dart';
import '../../core/constants/app_defaults.dart';
import '../../core/routes/app_routes.dart';
import 'components/coupon_code_field.dart';
import 'components/items_totals_price.dart';
import 'components/single_cart_item_tile.dart';
import 'empty_cart_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({
    super.key,
    this.isHomePage = false,
  });

  final bool isHomePage;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.isHomePage
          ? null
          : AppBar(
              leading: const AppBackButton(),
              title: const Text('Cart Page'),
            ),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: cartItemsNotifier,
          builder: (context, cartItems, child) {
            if (cartItems.isEmpty) {
              return const EmptyCartPage();
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    ...List.generate(
                      cartItems.length,
                      (index) => SingleCartItemTile(
                        product: cartItems[index],
                        index: index,
                      ),
                    ),
                    const CouponCodeField(),
                    const ItemTotalsAndPrice(),
                    SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.all(AppDefaults.padding),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(
                                context, AppRoutes.checkoutPage);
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
