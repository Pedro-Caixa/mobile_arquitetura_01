import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mobile_arquitetura_01/core/constants/api_constants.dart';
import 'package:mobile_arquitetura_01/core/error/exceptions.dart';
import 'package:mobile_arquitetura_01/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(int id);
}

/// Implementação que consome a API DummyJSON via `http`.
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProductModel>> getProducts() async {
    final url = Uri.parse(ApiConstants.baseUrl + ApiConstants.productsEndpoint);

    try {
      final response = await client.get(url).timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        // DummyJSON retorna { "products": [...], "total": n, ... }.
        final Map<String, dynamic> body =
            json.decode(response.body) as Map<String, dynamic>;
        final List<dynamic> jsonList = body['products'] as List<dynamic>;
        return jsonList
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Falha ao carregar produtos',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException(message: 'Erro de rede: ${e.toString()}');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    final url = Uri.parse(
      ApiConstants.baseUrl + ApiConstants.productByIdEndpoint(id),
    );

    try {
      final response = await client.get(url).timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final Map<String, dynamic> body =
            json.decode(response.body) as Map<String, dynamic>;
        return ProductModel.fromJson(body);
      } else {
        throw ServerException(
          message: 'Falha ao carregar o produto',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException(message: 'Erro de rede: ${e.toString()}');
    }
  }
}
