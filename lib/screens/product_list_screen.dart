// Yönerge material.dart kullanımını istiyor (ekstra paket yok).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';
import '../widgets/search_field.dart';

/// Ürün listesi: GridView ile kartlar, arama ve kategori filtresi.
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key, required this.args});

  /// Ana sayfadan gelen Route Arguments (kategori / arama metni).
  final ProductListArgs args;

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late final Future<List<Product>> _future;
  late final TextEditingController _searchController;
  String? _category;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = ProductRepository.instance.fetchProducts();
    _category = widget.args.category;
    _query = widget.args.query;
    _searchController = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
        actions: const [CartButton(), SizedBox(width: 4)],
      ),
      body: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Ürünler yüklenemedi: ${snapshot.error}'),
            );
          }
          final all = snapshot.data!;
          final filtered = ProductRepository.filter(
            all,
            query: _query,
            category: _category,
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: SearchField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              CategoryChips(
                categories: ProductRepository.categoriesOf(all),
                selected: _category,
                onSelected: (value) => setState(() => _category = value),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Text(
                  '${filtered.length} ürün listeleniyor',
                  style: const TextStyle(color: AppTheme.textMuted),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? const _EmptyResult()
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: filtered.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.72,
                            ),
                        itemBuilder: (context, index) {
                          final product = filtered[index];
                          return ProductCard(
                            product: product,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.productDetail,
                              arguments: product,
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EmptyResult extends StatelessWidget {
  const _EmptyResult();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 56, color: AppTheme.textMuted),
          SizedBox(height: 8),
          Text('Aramana uygun ürün bulunamadı.'),
        ],
      ),
    );
  }
}
