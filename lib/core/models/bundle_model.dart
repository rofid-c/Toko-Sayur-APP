class BundleModel {
  final int? id; // Tambahkan ID, bisa null jika tidak ada di DB
  final String name;
  final String cover;
  final List<String> itemNames; // Sederhanakan menjadi List<String>
  final double price;
  final double mainPrice;
  final String? weight; // Jadikan nullable karena tidak ada di DB
  final String? size;   // Jadikan nullable karena tidak ada di DB

  BundleModel({
    this.id,
    required this.name,
    required this.cover,
    required this.itemNames, // Langsung terima List<String>
    required this.price,
    required this.mainPrice,
    this.weight,
    this.size,
  });
}
