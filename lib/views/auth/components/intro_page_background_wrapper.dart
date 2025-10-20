import 'package:flutter/material.dart'; // ✅ Hapus cached_network_image karena tidak dipakai
// import 'package:cached_network_image/cached_network_image.dart'; // ❌ DIHAPUS

// import '../../../core/components/skeleton.dart'; // ✅ Tetap digunakan jika dipakai di tempat lain

class IntroLoginBackgroundWrapper extends StatelessWidget {
  const IntroLoginBackgroundWrapper({
    super.key,
    required this.imagePath, // 🔁 DIUBAH: dari imageURL jadi imagePath
  });

  final String imagePath; // 🔁 DIUBAH: dari imageURL jadi imagePath

  @override
  Widget build(BuildContext context) {
    return _IntroLoginBody(
      image: AssetImage(
          imagePath), // 🔁 DIUBAH: dari CachedNetworkImage → AssetImage
    );
  }
}

class _IntroLoginBody extends StatelessWidget {
  const _IntroLoginBody({
    required this.image,
  });

  final ImageProvider image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: image,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black12.withOpacity(0.1),
                  Colors.black12,
                  Colors.black54,
                  Colors.black54,
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
