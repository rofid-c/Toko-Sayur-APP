
import 'package:flutter/material.dart';
import '../../../core/components/product_tile_square.dart';
import '../../../core/components/title_and_action_button.dart';
import '../../../core/constants/app_defaults.dart';
import '../../../core/models/product_model.dart'; // <--- PERUBAHAN DI SINI
import '../../../core/routes/app_routes.dart';
import '../../../core/services/product_service.dart';

class OurNewItem extends StatefulWidget {
  const OurNewItem({
    Key? key,
  }) : super(key: key);

  @override
  _OurNewItemState createState() => _OurNewItemState();
}

class _OurNewItemState extends State<OurNewItem> {
  late Future<List<ProductModel>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductService().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Produk Terbaru',
          onTap: () => Navigator.pushNamed(context, AppRoutes.newItems),
        ),
        FutureBuilder<List<ProductModel>>(
          future: _productsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Tidak ada produk.'));
            }

            final products = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: AppDefaults.padding),
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  products.length,
                  (index) => ProductTileSquare(data: products[index]),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
