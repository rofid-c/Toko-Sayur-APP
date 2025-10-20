class BundleModel {
  String name;
  String cover;
  List<Map<String, String>> items; // ✅ Ubah dari List<String> ke List<Map>
  double price;
  double mainPrice;
  String weight;
  String size;

  BundleModel({
    required this.name,
    required this.cover,
    required this.items,
    required this.price,
    required this.mainPrice,
    required this.weight,
    required this.size,
  });

  /// Tambahkan getter ini ⬇️
  List<String> get itemNames {
    return items.map((item) => item['name'] ?? '').toList();
  }
}
