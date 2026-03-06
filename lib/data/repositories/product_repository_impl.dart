import 'package:mobile_arquitetura_01/core/error/exceptions.dart';
import 'package:mobile_arquitetura_01/core/error/failures.dart';
import 'package:mobile_arquitetura_01/data/datasources/product_remote_data_source.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Product>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return products;
    } on ServerException catch (e) {
      throw ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      );
    } on NetworkException catch (e) {
      throw NetworkFailure(message: e.message);
    } catch (e) {
      throw ParsingFailure(message: 'Error parsing products: ${e.toString()}');
    }
  }
}
