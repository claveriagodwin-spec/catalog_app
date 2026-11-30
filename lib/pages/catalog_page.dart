import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_tile.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final List<Product> items;
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const CatalogPage({
    super.key,
    required this.items,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  void openProduct(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: product,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TechVault',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: onThemeToggle,
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // Mobile: below 600 pixels
          if (width < 600) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];

                return ProductTile(
                  product: product,
                  onTap: () => openProduct(
                    context,
                    product,
                  ),
                );
              },
            );
          }

          // Tablet and desktop: grid layout
          final columns = width < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return ProductCard(
                product: product,
                onTap: () => openProduct(
                  context,
                  product,
                ),
              );
            },
          );
        },
      ),
    );
  }
}