import 'package:http/http.dart' as http;
import 'package:mobile_arquitetura_01/data/datasources/product_remote_data_source.dart';
import 'package:mobile_arquitetura_01/data/repositories/product_repository_impl.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';
import 'package:mobile_arquitetura_01/presentation/providers/product_provider.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() {
    return _instance;
  }

  ServiceLocator._internal();

  late http.Client _httpClient;
  late ProductRemoteDataSource _remoteDataSource;
  late ProductRepository _productRepository;
  late ProductProvider _productProvider;

  void setup() {
    _httpClient = http.Client();
    _remoteDataSource = ProductRemoteDataSourceImpl(client: _httpClient);

    _productRepository = ProductRepositoryImpl(
      remoteDataSource: _remoteDataSource,
    );

    _productProvider = ProductProvider(repository: _productRepository);
  }

  ProductProvider get productProvider => _productProvider;
  ProductRepository get productRepository => _productRepository;
  ProductRemoteDataSource get remoteDataSource => _remoteDataSource;
}
