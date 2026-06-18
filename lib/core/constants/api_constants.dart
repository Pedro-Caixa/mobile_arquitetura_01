/// Centraliza os endpoints da API DummyJSON usada pelo aplicativo.
class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';

  // ============================================
  // AUTH
  // ============================================
  static const String loginEndpoint = '/auth/login';

  // ============================================
  // PRODUCTS
  // ============================================
  static const String productsEndpoint = '/products';

  /// Monta a URL de detalhe de um produto: `/products/{id}`.
  static String productByIdEndpoint(int id) => '$productsEndpoint/$id';

  static const Duration timeout = Duration(seconds: 30);
}
