import 'package:flutter/material.dart';
import 'package:grocery/core/constants/app_defaults.dart';
import 'package:provider/provider.dart';

import '../../core/components/app_back_button.dart';
import '../../core/components/product_tile_square.dart';
import '../../core/providers/wishlist_provider.dart';
import 'empty_save_page.dart';

class SavePage extends StatelessWidget {
  const SavePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        final wishlist = wishlistProvider.wishlist;

        if (wishlist.isEmpty) {
          return const EmptySavePage();
        } else {
          return Scaffold(
            appBar: AppBar(
              leading: const AppBackButton(),
              title: const Text('Produk Tersimpan'),
            ),
            body: GridView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDefaults.padding,
                vertical: AppDefaults.padding,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.58,
              ),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final product = wishlist[index];
                return ProductTileSquare(data: product);
              },
            ),
          );
        }
      },
    );
  }
}
