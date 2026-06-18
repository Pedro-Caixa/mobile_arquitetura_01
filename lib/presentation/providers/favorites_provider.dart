import 'package:flutter/material.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';

/// Controla a lista de produtos favoritos.
///
/// Usa `ChangeNotifier`: ao adicionar ou remover um favorito, `notifyListeners`
/// dispara a atualização automática de toda a UI que observa este provider
/// (cards, ícone de coração e tela de favoritos).
class FavoritesProvider extends ChangeNotifier {
  final List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);
  int get count => _favorites.length;

  /// Verifica se um produto já está marcado como favorito.
  bool isFavorite(Product product) =>
      _favorites.any((p) => p.id == product.id);

  /// Adiciona ou remove o produto da lista de favoritos.
  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      removeFavorite(product);
    } else {
      addFavorite(product);
    }
  }

  void addFavorite(Product product) {
    if (!isFavorite(product)) {
      _favorites.add(product);
      notifyListeners();
    }
  }

  void removeFavorite(Product product) {
    _favorites.removeWhere((p) => p.id == product.id);
    notifyListeners();
  }
}
