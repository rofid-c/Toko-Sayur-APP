class ProductModel {
  final String id;
  String name;
  String weight;
  String cover;
  List<String> images;
  double price;
  double mainPrice;
  int quantity;

  ProductModel({
    required this.id,
    required this.name,
    required this.weight,
    required this.cover,
    required this.images,
    required this.price,
    required this.mainPrice,
    this.quantity = 1,
  });

  ProductModel copyWith({int? quantity}) {
    return ProductModel(
      id: id,
      name: name,
      weight: weight,
      cover: cover,
      images: images,
      price: price,
      mainPrice: mainPrice,
      quantity: quantity ?? this.quantity,
    );
  }
}
