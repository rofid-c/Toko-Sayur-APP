import 'package:flutter/material.dart';
import '../../core/components/app_back_button.dart';
import '../../core/components/buy_now_row_button.dart';
import '../../core/components/price_and_quantity.dart';
import '../../core/components/product_images_slider.dart';
import '../../core/components/review_row_button.dart';
import '../../core/constants/constants.dart';
import '../../core/constants/dummy_data.dart';
import '../../core/routes/app_routes.dart';
import 'components/bundle_meta_data.dart';
import 'components/bundle_pack_details.dart';

class BundleProductDetailsPage extends StatelessWidget {
  final int index; // ✅ Tambah index

  const BundleProductDetailsPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final bundle = Dummy.bundles[index];

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Bundle Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProductImagesSlider(
              images: [bundle.cover],
            ),
            Padding(
              padding: const EdgeInsets.all(AppDefaults.padding),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      bundle.name,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ),
                  PriceAndQuantityRow(
                    currentPrice: bundle.price,
                    orginalPrice: bundle.mainPrice,
                    quantity: 0,
                  ),
                  const SizedBox(height: AppDefaults.padding / 2),
                  BundleMetaData(
                    weight: bundle.weight,
                    size: bundle.size,
                    items: bundle.items.length,
                  ),
                  PackDetails(packItems: bundle.items),
                  const ReviewRowButton(totalStars: 5),
                  const Divider(thickness: 0.1),
                  BuyNowRow(
                    onBuyButtonTap: () {
                      Navigator.pushNamed(context, AppRoutes.checkoutPage);
                    },
                    onCartButtonTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
