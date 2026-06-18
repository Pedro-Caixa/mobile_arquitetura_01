import 'package:flutter/material.dart';
import 'package:mobile_arquitetura_01/core/error/failures.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';

/// Estado da tela de detalhes. Recebe o produto selecionado para exibição
/// imediata e, em paralelo, recarrega os dados via `GET /products/{id}`.
class ProductDetailProvider extends ChangeNotifier {
  final ProductRepository repository;

  ProductDetailProvider({required this.repository, Product? initial})
      : _product = initial;

  Product? _product;
  bool _isLoading = false;
  String? _error;

  Product? get product => _product;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchProductById(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _product = await repository.getProductById(id);
    } catch (e) {
      _error = e is Failure ? e.message : 'Erro ao carregar o produto';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
