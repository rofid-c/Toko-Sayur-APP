import '../../../core/constants/app_images.dart';
import 'onboarding_model.dart';

class OnboardingData {
  static List<OnboardingModel> items = [
    OnboardingModel(
      imageAsset: AppImages.onboarding1, // 🔁 [DIUBAH]
      headline: 'Browse all the category',
      description: '',
    ),
    OnboardingModel(
      imageAsset: AppImages.onboarding2, // 🔁 [DIUBAH]
      headline: 'Amazing Discounts & Offers',
      description: '',
    ),
    OnboardingModel(
      imageAsset: AppImages.onboarding3, // 🔁 [DIUBAH]
      headline: 'Delivery in 30 Min',
      description: '',
    ),
  ];
}
