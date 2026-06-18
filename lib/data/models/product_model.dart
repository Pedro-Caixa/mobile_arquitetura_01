import 'package:mobile_arquitetura_01/domain/entities/product.dart';

/// Modelo de dados do produto, ajustado para o formato do DummyJSON.
///
/// Diferenças em relação a outras APIs: a imagem principal vem em
/// `thumbnail`, a `rating` é um número direto (não um objeto) e existe
/// uma lista `images` com a galeria.
class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.category,
    required super.brand,
    required super.rating,
    required super.stock,
    required super.discountPercentage,
    required super.thumbnail,
    required super.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      brand: json['brand'] as String? ?? 'Sem marca',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'brand': brand,
      'rating': rating,
      'stock': stock,
      'discountPercentage': discountPercentage,
      'thumbnail': thumbnail,
      'images': images,
    };
  }
}
