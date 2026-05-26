import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/sample_data.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ProductListingScreen extends StatelessWidget {
  const ProductListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildAppBar(context)),
            SliverToBoxAdapter(child: _buildHero(context)),
            SliverToBoxAdapter(child: _buildFilterBar(context)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              sliver: SliverGrid.builder(
                itemCount: listingProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  final product = listingProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product))),
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Icon(Icons.menu, color: AppTheme.primary),
          Text('Vivid Midnight', style: TextStyle(color: AppTheme.onSurface, fontWeight: FontWeight.w900, fontSize: 22)),
          Icon(Icons.search, color: AppTheme.primary),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('The Autumn Curation', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppTheme.primary, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          Text('ESSENTIAL NOIR PIECES.', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 44, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.tune, color: AppTheme.primary),
              const SizedBox(width: 12),
              Text('Filter & Sort', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface)),
              const Spacer(),
              Text('Showing ${listingProducts.length} Items', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _FilterChip(label: 'All', active: true),
              const SizedBox(width: 12),
              _FilterChip(label: 'Dresses'),
              const SizedBox(width: 12),
              _FilterChip(label: 'Outerwear'),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;

  const _FilterChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
      decoration: BoxDecoration(
        color: active ? AppTheme.primary : AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: active ? Colors.transparent : AppTheme.outlineVariant.withOpacity(0.18)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: active ? AppTheme.onPrimaryContainer : AppTheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
