
import 'package:flutter/material.dart';
import 'package:grocery/core/constants/app_defaults.dart';
import 'package:provider/provider.dart';

import '../../core/components/app_back_button.dart';
import '../../core/components/product_tile_square.dart';
import '../../core/components/skeleton.dart';
import '../../core/providers/wishlist_provider.dart';
import 'empty_save_page.dart';

class SavePage extends StatelessWidget {
  const SavePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Produk Tersimpan'),
      ),
      body: Consumer<WishlistProvider>(
        builder: (context, wishlistProvider, child) {
          // Tampilkan indikator loading saat data diambil
          if (wishlistProvider.isLoading) {
            return GridView.builder(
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
              itemCount: 6, // Tampilkan beberapa skeleton loading
              itemBuilder: (context, index) {
                return const Skeleton(height: 250);
              },
            );
          }

          // DIUBAH: Menggunakan nama properti yang benar dari provider
          final wishlist = wishlistProvider.wishlistItems;

          // Jika setelah loading selesai dan wishlist kosong, tampilkan halaman kosong
          if (wishlist.isEmpty) {
            return const EmptySavePage();
          } else {
            // Jika ada data, tampilkan produk
            return GridView.builder(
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
            );
          }
        },
      ),
    );
  }
}
