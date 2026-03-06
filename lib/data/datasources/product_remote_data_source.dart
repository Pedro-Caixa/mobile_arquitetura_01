import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mobile_arquitetura_01/core/constants/api_constants.dart';
import 'package:mobile_arquitetura_01/core/error/exceptions.dart';
import 'package:mobile_arquitetura_01/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProductModel>> getProducts() async {
    final url = Uri.parse(ApiConstants.baseUrl + ApiConstants.productsEndpoint);
    
    try {
      final response = await client.get(url).timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final products = jsonList
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();
        return products;
      } else {
        throw ServerException(
          message: 'Failed to load products',
          statusCode: response.statusCode,
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }
}
