import 'dart:convert';

class OnboardingModel {
  String imageAsset; // 🔁 [DIUBAH] dari imageUrl ke imageAsset
  String headline;
  String description;

  OnboardingModel({
    required this.imageAsset,
    required this.headline,
    required this.description,
  });

  OnboardingModel copyWith({
    String? imageAsset,
    String? headline,
    String? description,
  }) {
    return OnboardingModel(
      imageAsset: imageAsset ?? this.imageAsset,
      headline: headline ?? this.headline,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'imageAsset': imageAsset,
      'headline': headline,
      'description': description,
    };
  }

  factory OnboardingModel.fromMap(Map<String, dynamic> map) {
    return OnboardingModel(
      imageAsset: map['imageAsset'] ?? '',
      headline: map['headline'] ?? '',
      description: map['description'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory OnboardingModel.fromJson(String source) =>
      OnboardingModel.fromMap(json.decode(source));

  @override
  String toString() =>
      'OnboardingModel(imageAsset: $imageAsset, headline: $headline, description: $description)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OnboardingModel &&
        other.imageAsset == imageAsset &&
        other.headline == headline &&
        other.description == description;
  }

  @override
  int get hashCode =>
      imageAsset.hashCode ^ headline.hashCode ^ description.hashCode;
}
