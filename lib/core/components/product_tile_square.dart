
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grocery/core/providers/cart_provider.dart'; // DIUBAH
import 'package:grocery/core/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

import '../constants/constants.dart';
import '../models/product_model.dart';
import '../routes/app_routes.dart';
import 'network_image.dart';

class ProductTileSquare extends StatelessWidget {
  const ProductTileSquare({
    super.key,
    required this.data,
  });

  final ProductModel data;

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        final isSaved = wishlistProvider.isExist(data);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding / 2),
          child: Material(
            borderRadius: AppDefaults.borderRadius,
            color: AppColors.scaffoldBackground,
            child: InkWell(
              borderRadius: AppDefaults.borderRadius,
              onTap: () => Navigator.pushNamed(context, AppRoutes.productDetails, arguments: data),
              child: Container(
               // width: 176,
                // height: 296, // DIHAPUS untuk memperbaiki overflow
                padding: const EdgeInsets.all(AppDefaults.padding),
                decoration: BoxDecoration(
                  border: Border.all(width: 0.1, color: AppColors.placeholder),
                  borderRadius: AppDefaults.borderRadius,
                ),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(AppDefaults.padding / 2),
                          child: AspectRatio(
                            aspectRatio: 1 / 1,
                            child: data.cover.startsWith('http')
                                ? NetworkImageWithLoader(data.cover, fit: BoxFit.contain)
                                : Image.asset(data.cover, fit: BoxFit.contain),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(data.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const Spacer(),
                        Text(data.weight),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rp${data.price.toInt()}',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.black),
                                ),
                                Text(
                                  'Rp${data.mainPrice.toInt()}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 32,
                              child: ElevatedButton(
                                onPressed: () {
                                  // --- PERUBAHAN UTAMA ---
                                  // Menggunakan CartProvider untuk menambah item
                                  Provider.of<CartProvider>(context, listen: false).addItem(data);

                                  // Memberi feedback ke pengguna
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Item ditambahkan ke keranjang'),
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: const CircleBorder(),
                                ),
                                child: SvgPicture.asset(AppIcons.shoppingCart),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: () {
                          wishlistProvider.toggleWishlist(data);
                        },
                        icon: Icon(
                          isSaved ? Icons.favorite : Icons.favorite_border,
                          color: isSaved ? Colors.red : Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
