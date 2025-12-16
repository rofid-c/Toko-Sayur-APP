import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

// Import yang diperlukan
import 'package:grocery/core/models/product_model.dart';
import 'package:grocery/core/providers/cart_provider.dart';
import 'package:grocery/core/providers/wishlist_provider.dart';

// Import komponen UI
import '../../core/components/app_back_button.dart';
import '../../core/components/buy_now_row_button.dart';
import '../../core/components/price_and_quantity.dart';
import '../../core/components/product_images_slider.dart';
import '../../core/components/review_row_button.dart';
import '../../core/constants/app_defaults.dart';
import '../../core/constants/app_icons.dart';
import '../../core/routes/app_routes.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(widget.product.name),
        actions: [
          Consumer<WishlistProvider>(
            builder: (context, wishlistProvider, child) {
              final isWishlisted = wishlistProvider.isExist(widget.product);
              return IconButton(
                onPressed: () {
                  wishlistProvider.toggleWishlist(widget.product);
                },
                icon: SvgPicture.asset(
                  isWishlisted ? AppIcons.heartActive : AppIcons.heartOutlined,
                ),
              );
            },
          ),
          const SizedBox(width: AppDefaults.padding),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
          child: BuyNowRow(
            onBuyButtonTap: () {
              // TODO: Implement navigation to checkout with the current item
              Navigator.pushNamed(context, AppRoutes.checkoutPage);
            },
            onCartButtonTap: () {
              // Menggunakan CartProvider untuk menambahkan item
              final cartProvider = Provider.of<CartProvider>(context, listen: false);

              // Logika untuk menambahkan item dengan kuantitas yang dipilih.
              // Ini memanggil `addItem` berulang kali. Meskipun tidak ideal,
              // ini memastikan kuantitas yang benar ditambahkan ke keranjang.
              for (int i = 0; i < _quantity; i++) {
                cartProvider.addItem(widget.product);
              }

              // Menampilkan notifikasi kepada pengguna
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      '$_quantity ${widget.product.name} telah ditambahkan ke troli Anda'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDefaults.padding),
                  ),
                  action: SnackBarAction(
                    label: 'Lihat Troli',
                    textColor: Colors.white,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.cartPage);
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProductImagesSlider(images: widget.product.images),
            Padding(
              padding: const EdgeInsets.all(AppDefaults.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text('Berat: ${widget.product.weight}'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
              child: PriceAndQuantityRow(
                currentPrice: widget.product.price,
                orginalPrice: widget.product.mainPrice,
                quantity: _quantity,
                onQuantityChange: (newQuantity) {
                  setState(() {
                    _quantity = newQuantity;
                  });
                },
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(AppDefaults.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rincian Produk',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ini adalah ${widget.product.name.toLowerCase()} yang segar dan berkualitas tinggi. Sempurna untuk makanan harian Anda!',
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDefaults.padding),
              child: Column(
                children: [
                  Divider(thickness: 0.1),
                  ReviewRowButton(totalStars: 5),
                  Divider(thickness: 0.1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
