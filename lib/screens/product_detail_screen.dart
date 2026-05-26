import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String selectedSize = 'S';
  String selectedColor = 'Midnight';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImage(context),
                    const SizedBox(height: 22),
                    _buildHeader(context),
                    const SizedBox(height: 18),
                    _buildDescription(context),
                    const SizedBox(height: 20),
                    _buildSelectors(context),
                    const SizedBox(height: 20),
                    _buildBentoGrid(context),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: ElevatedButton.icon(
          onPressed: () {
            context.read<CartProvider>().addProduct(widget.product);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to bag')));
          },
          icon: const Icon(Icons.shopping_bag, color: Colors.white),
          label: const Text('Add to Bag', style: TextStyle(fontWeight: FontWeight.w800)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryContainer,
            foregroundColor: AppTheme.onPrimaryContainer,
            minimumSize: const Size.fromHeight(62),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, color: AppTheme.primary),
          ),
          Text(widget.product.category, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          Row(children: const [Icon(Icons.search, color: AppTheme.primary), SizedBox(width: 12), Icon(Icons.shopping_bag, color: AppTheme.primary)]),
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return AspectRatio(
      aspectRatio: 3 / 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.network(widget.product.imageUrl, fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.product.name, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 32, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text('LKR ${widget.product.price.toStringAsFixed(0)}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppTheme.primary, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(color: AppTheme.surfaceContainerHigh, borderRadius: BorderRadius.circular(18)),
            padding: const EdgeInsets.all(14),
            child: const Icon(Icons.favorite_outline, color: AppTheme.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('The Silhouette', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.primary, letterSpacing: 1.8)),
          const SizedBox(height: 14),
          Text(widget.product.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.onSurfaceVariant, height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildSelectors(BuildContext context) {
    return ResponsiveRow(
      children: [
        _SelectorCard(
          title: 'Select Size',
          subtitle: 'Size Guide',
          child: Row(
            children: ['XS', 'S', 'M', 'L'].map((size) {
              final active = selectedSize == size;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  label: Text(size, style: TextStyle(color: active ? AppTheme.primary : AppTheme.onSurface)),
                  selected: active,
                  onSelected: (_) => setState(() => selectedSize = size),
                  selectedColor: AppTheme.primary.withOpacity(0.15),
                  backgroundColor: AppTheme.surfaceContainerLow,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: active ? AppTheme.primary : AppTheme.outlineVariant.withOpacity(0.2))),
                ),
              );
            }).toList(),
          ),
        ),
        _SelectorCard(
          title: 'Tonal Palette',
          child: Row(
            children: [
              _ColorDot(color: AppTheme.surface, label: 'Midnight', selected: selectedColor == 'Midnight', onTap: () => setState(() => selectedColor = 'Midnight')),
              const SizedBox(width: 12),
              _ColorDot(color: const Color(0xFF35155D), label: 'Electric', selected: selectedColor == 'Electric', onTap: () => setState(() => selectedColor = 'Electric')),
              const SizedBox(width: 12),
              _ColorDot(color: const Color(0xFF1C1B1B), label: 'Obsidian', selected: selectedColor == 'Obsidian', onTap: () => setState(() => selectedColor = 'Obsidian')),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBentoGrid(BuildContext context) {
    final features = [
      {'icon': Icons.thermostat, 'label': 'Temperature Regulating'},
      {'icon': Icons.eco, 'label': 'Organic Fibers'},
      {'icon': Icons.diamond, 'label': 'Limited Edition'},
      {'icon': Icons.local_shipping, 'label': 'Global Express'},
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: features.length,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (context, index) {
        final feature = features[index];
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.16)),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(feature['icon'] as IconData, color: AppTheme.primary, size: 26),
              const SizedBox(height: 12),
              Text(feature['label'] as String, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurface, fontWeight: FontWeight.w700, fontSize: 11, letterSpacing: 0.8)),
            ],
          ),
        );
      },
    );
  }
}

class ResponsiveRow extends StatelessWidget {
  final List<Widget> children;

  const ResponsiveRow({required this.children});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).size.width > 720) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children
            .map((child) => Expanded(child: Padding(padding: const EdgeInsets.only(right: 14), child: child)))
            .toList(),
      );
    }
    return Column(
      children: children
          .map((child) => Padding(padding: const EdgeInsets.only(bottom: 14), child: child))
          .toList(),
    );
  }
}

class _SelectorCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _SelectorCard({required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title.toUpperCase(), style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10, letterSpacing: 1.6)),
              if (subtitle != null)
                Text(subtitle!.toUpperCase(), style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.primary.withOpacity(0.95), fontSize: 10, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ColorDot({required this.color, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              border: Border.all(color: selected ? AppTheme.primary : AppTheme.outlineVariant.withOpacity(0.25), width: selected ? 2.5 : 1.2),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 8)),
        ],
      ),
    );
  }
}
