import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/components/app_back_button.dart';
import '../../core/components/bundle_tile_square.dart';
import '../../core/constants/constants.dart';
import '../../core/models/bundle_model.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/product_service.dart';

class PopularPackPage extends StatefulWidget {
  const PopularPackPage({super.key});

  @override
  _PopularPackPageState createState() => _PopularPackPageState();
}

class _PopularPackPageState extends State<PopularPackPage> {
  late Future<List<BundleModel>> _bundlesFuture;

  @override
  void initState() {
    super.initState();
    _bundlesFuture = ProductService().getBundles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Packs'),
        leading: const AppBackButton(),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
              child: FutureBuilder<List<BundleModel>>(
                future: _bundlesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Tidak ada paket.'));
                  }

                  final bundles = snapshot.data!;

                  return GridView.builder(
                    padding: const EdgeInsets.only(
                      top: AppDefaults.padding,
                      bottom: 100, // Ruang untuk tombol di bawah
                    ),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 200,
                      // DIUBAH: Memberikan lebih banyak ruang vertikal untuk menghilangkan OVERFLOW
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: bundles.length,
                    itemBuilder: (context, index) {
                      return BundleTileSquare(
                        data: bundles[index],
                        index: index,
                      );
                    },
                  );
                },
              ),
            ),

            /// Tombol fixed di bawah layar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(AppDefaults.padding),
                color: Theme.of(context).scaffoldBackgroundColor,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.createMyPack);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(AppIcons.shoppingBag),
                      const SizedBox(width: AppDefaults.padding),
                      const Text('Create Own Pack'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
