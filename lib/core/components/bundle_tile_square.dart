import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import 'package:grocery/core/models/product_model.dart';
import 'package:grocery/core/providers/cart_provider.dart';

import '../constants/constants.dart';
import '../models/bundle_model.dart';
import '../routes/app_routes.dart';
import 'network_image.dart';

class BundleTileSquare extends StatelessWidget {
  const BundleTileSquare({
    super.key,
    required this.data,
    required this.index,
  });

  final BundleModel data;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.scaffoldBackground,
      borderRadius: AppDefaults.borderRadius,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.bundleProduct,
            arguments: index,
          );
        },
        borderRadius: AppDefaults.borderRadius,
        child: Container(
          width: 176,
          height: 300,
          padding: const EdgeInsets.all(AppDefaults.padding),
          decoration: BoxDecoration(
            border: Border.all(width: 0.1, color: AppColors.placeholder),
            borderRadius: AppDefaults.borderRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppDefaults.padding / 2),
                child: AspectRatio(
                  aspectRatio: 1 / 1,
                  child: data.cover.startsWith('http')
                      ? NetworkImageWithLoader(
                          data.cover,
                          fit: BoxFit.contain,
                        )
                      : Image.asset(
                          data.cover,
                          fit: BoxFit.contain,
                        ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                data.name,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: Colors.black),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Text(
                data.itemNames.join(', '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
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
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: Colors.black),
                      ),
                      const SizedBox(width: 4),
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
                        final product = ProductModel(
                          id: 'bundle_${data.name}',
                          name: data.name,
                          cover: data.cover,
                          images: [data.cover],
                          price: data.price,
                          mainPrice: data.mainPrice,
                          weight: data.itemNames.join(', '),
                        );
                        // Menggunakan CartProvider untuk menambah item
                        Provider.of<CartProvider>(context, listen: false)
                            .addItem(product);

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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
