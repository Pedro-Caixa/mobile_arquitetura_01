import 'package:http/http.dart' as http;
import 'package:mobile_arquitetura_01/core/session/session_manager.dart';
import 'package:mobile_arquitetura_01/data/datasources/auth_remote_data_source.dart';
import 'package:mobile_arquitetura_01/data/datasources/product_remote_data_source.dart';
import 'package:mobile_arquitetura_01/data/repositories/auth_repository_impl.dart';
import 'package:mobile_arquitetura_01/data/repositories/product_repository_impl.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/domain/repositories/auth_repository.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';
import 'package:mobile_arquitetura_01/presentation/providers/auth_provider.dart';
import 'package:mobile_arquitetura_01/presentation/providers/favorites_provider.dart';
import 'package:mobile_arquitetura_01/presentation/providers/product_detail_provider.dart';
import 'package:mobile_arquitetura_01/presentation/providers/product_provider.dart';

/// Container de injeção de dependências (Service Locator).
///
/// Monta a cadeia: cliente HTTP → data sources → repositórios → sessão →
/// providers, mantendo as camadas desacopladas.
class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() => _instance;

  ServiceLocator._internal();

  late http.Client _httpClient;
  late SessionManager _sessionManager;

  late ProductRemoteDataSource _productRemoteDataSource;
  late AuthRemoteDataSource _authRemoteDataSource;

  late ProductRepository _productRepository;
  late AuthRepository _authRepository;

  late ProductProvider _productProvider;
  late AuthProvider _authProvider;
  late FavoritesProvider _favoritesProvider;

  void setup() {
    _httpClient = http.Client();
    _sessionManager = SessionManager();

    // Data sources.
    _productRemoteDataSource =
        ProductRemoteDataSourceImpl(client: _httpClient);
    _authRemoteDataSource = AuthRemoteDataSourceImpl(client: _httpClient);

    // Repositórios.
    _productRepository =
        ProductRepositoryImpl(remoteDataSource: _productRemoteDataSource);
    _authRepository =
        AuthRepositoryImpl(remoteDataSource: _authRemoteDataSource);

    // Providers (estado da UI).
    _productProvider = ProductProvider(repository: _productRepository);
    _authProvider = AuthProvider(
      repository: _authRepository,
      sessionManager: _sessionManager,
    );
    _favoritesProvider = FavoritesProvider();
  }

  ProductProvider get productProvider => _productProvider;
  AuthProvider get authProvider => _authProvider;
  FavoritesProvider get favoritesProvider => _favoritesProvider;
  SessionManager get sessionManager => _sessionManager;

  /// Cria um provider de detalhe por tela (escopo local).
  ProductDetailProvider createProductDetailProvider({Product? initial}) {
    return ProductDetailProvider(
      repository: _productRepository,
      initial: initial,
    );
  }
}
