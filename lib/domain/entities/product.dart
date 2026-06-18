/// Entidade de domínio que representa um produto da API DummyJSON.
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String brand;
  final double rating;
  final int stock;
  final double discountPercentage;

  /// Imagem principal (campo `thumbnail` no DummyJSON).
  final String thumbnail;

  /// Galeria de imagens (campo `images` no DummyJSON).
  final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.brand,
    required this.rating,
    required this.stock,
    required this.discountPercentage,
    required this.thumbnail,
    required this.images,
  });

  @override
  String toString() => 'Product(id: $id, title: $title, price: $price)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Product && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
