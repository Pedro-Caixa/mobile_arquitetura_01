import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_arquitetura_01/core/di/service_locator.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/presentation/providers/favorites_provider.dart';
import 'package:mobile_arquitetura_01/presentation/providers/product_detail_provider.dart';

/// Tela de detalhes do produto.
///
/// Recebe o produto selecionado (envio do produto selecionado) e ainda
/// recarrega os dados via `GET /products/{id}`.
class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          ServiceLocator().createProductDetailProvider(initial: product)
            ..fetchProductById(product.id),
      child: const _ProductDetailView(),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView();

  @override
  Widget build(BuildContext context) {
    final detail = context.watch<ProductDetailProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final product = detail.product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
        actions: [
          if (product != null)
            IconButton(
              tooltip: favorites.isFavorite(product)
                  ? 'Remover dos favoritos'
                  : 'Adicionar aos favoritos',
              icon: Icon(
                favorites.isFavorite(product)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () => favorites.toggleFavorite(product),
            ),
        ],
      ),
      body: _buildBody(context, detail),
    );
  }

  Widget _buildBody(BuildContext context, ProductDetailProvider detail) {
    final product = detail.product;

    // Sem dados ainda e carregando: indicador de carregamento.
    if (product == null && detail.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Sem dados e com erro: tratamento de erro.
    if (product == null && detail.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            detail.error!,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    if (product == null) {
      return const Center(child: Text('Produto não encontrado'));
    }

    final imageUrl =
        product.images.isNotEmpty ? product.images.first : product.thumbnail;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 300,
            color: Colors.grey[200],
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(
                Icons.image_not_supported,
                size: 96,
                color: Colors.grey[400],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Chip(
                      label: Text(product.category),
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    Text(' ${product.rating.toStringAsFixed(1)}'),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'R\$ ${product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.green[700],
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Marca: ${product.brand}  •  Estoque: ${product.stock}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
                const Divider(height: 32),
                Text(
                  'Descrição',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Voltar'),
                    // Navegação de volta usando Navigator.pop.
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
