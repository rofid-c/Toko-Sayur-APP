import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'components/intro_page_background_wrapper.dart';
import 'components/intro_page_body_area.dart';

class IntroLoginPage extends StatelessWidget {
  const IntroLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          IntroLoginBackgroundWrapper(imagePath: AppImages.introBackground1),
          IntroPageBodyArea(),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';

// class IntroLoginBackgroundWrapper extends StatelessWidget {
//   final String imageURL;

//   const IntroLoginBackgroundWrapper({super.key, required this.imageURL});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox.expand(
//       child: Image.asset(
//         imageURL,
//         fit: BoxFit.cover,
//       ),
//     );
//   }
// }
