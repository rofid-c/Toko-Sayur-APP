import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart';
import '../../../core/constants/app_images.dart'; // ✅ tambahkan jika pakai AppImages

class AdSpace extends StatelessWidget {
  const AdSpace({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: const AspectRatio(
          aspectRatio: 16 / 9,
          // 🔁 [DIUBAH] dari NetworkImageWithLoader ke Image.asset
          child: Image(
            image: AssetImage(AppImages.adBanner), // ✅ dari asset
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
