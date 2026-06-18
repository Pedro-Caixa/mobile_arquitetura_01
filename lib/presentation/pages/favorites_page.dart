import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_arquitetura_01/presentation/pages/product_detail_page.dart';
import 'package:mobile_arquitetura_01/presentation/providers/favorites_provider.dart';

/// Lista os produtos marcados como favoritos e permite removê-los.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final items = favorites.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: items.isEmpty
          ? const Center(child: Text('Nenhum produto favorito ainda'))
          : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final product = items[index];
                return ListTile(
                  leading: SizedBox(
                    width: 56,
                    height: 56,
                    child: Image.network(
                      product.thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image_not_supported),
                    ),
                  ),
                  title: Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text('R\$ ${product.price.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    tooltip: 'Remover dos favoritos',
                    onPressed: () => favorites.removeFavorite(product),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailPage(product: product),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
