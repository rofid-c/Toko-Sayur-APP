
import 'package:flutter/material.dart';
import '../../../core/components/bundle_tile_square.dart';
import '../../../core/components/title_and_action_button.dart';
import '../../../core/constants/app_defaults.dart';
import '../../../core/models/bundle_model.dart'; // <--- PERUBAHAN DI SINI
import '../../../core/routes/app_routes.dart';
import '../../../core/services/product_service.dart';

class PopularPacks extends StatefulWidget {
  const PopularPacks({
    Key? key,
  }) : super(key: key);

  @override
  _PopularPacksState createState() => _PopularPacksState();
}

class _PopularPacksState extends State<PopularPacks> {
  late Future<List<BundleModel>> _bundlesFuture;

  @override
  void initState() {
    super.initState();
    _bundlesFuture = ProductService().getBundles();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Paket Populer',
          onTap: () => Navigator.pushNamed(context, AppRoutes.popularItems),
        ),
        FutureBuilder<List<BundleModel>>(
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

            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: AppDefaults.padding),
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  bundles.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: AppDefaults.padding),
                    child: BundleTileSquare(data: bundles[index], index: index),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
