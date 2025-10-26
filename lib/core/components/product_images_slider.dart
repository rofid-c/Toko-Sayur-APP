import 'package:flutter/material.dart';

import '../../views/home/components/animated_dots.dart';
import '../constants/constants.dart';
import 'network_image.dart';

class ProductImagesSlider extends StatefulWidget {
  const ProductImagesSlider({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  State<ProductImagesSlider> createState() => _ProductImagesSliderState();
}

class _ProductImagesSliderState extends State<ProductImagesSlider> {
  late PageController controller;
  int currentIndex = 0;

  List<String> images = [];

  @override
  void initState() {
    super.initState();
    images = widget.images;
    controller = PageController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // ✅ HELPER: Check if the path is a network URL
  bool _isUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppDefaults.padding),
      decoration: BoxDecoration(
        color: AppColors.coloredBackground,
        borderRadius: AppDefaults.borderRadius,
      ),
      height: MediaQuery.of(context).size.height * 0.35,
      // ❌ REMOVED: Stack and Positioned widget that contained the heart icon.
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              onPageChanged: (v) {
                currentIndex = v;
                setState(() {});
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  child: AspectRatio(
                    aspectRatio: 1 / 1,
                    child: _isUrl(images[index])
                        ? NetworkImageWithLoader(images[index], fit: BoxFit.contain)
                        : Image.asset(images[index], fit: BoxFit.contain),
                  ),
                );
              },
              itemCount: images.length,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDefaults.padding),
            child: AnimatedDots(
              totalItems: images.length,
              currentIndex: currentIndex,
            ),
          )
        ],
      ),
    );
  }
}
