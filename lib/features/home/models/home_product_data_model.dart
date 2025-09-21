class HomeProductDataModel {
  final int id;
  final String name;
  final String category;
  final double price;
  final int quantity;
  final String unit;
  final bool isOrganic;
  final String imageUrl;
  HomeProductDataModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    required this.unit,
    required this.isOrganic,
    required this.imageUrl,
  });
}
