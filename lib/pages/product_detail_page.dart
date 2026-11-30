import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.2,
              child: Image.asset(
                product.imagePath,
                width: double.infinity,
                fit: BoxFit.contain,
                semanticLabel: product.name,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(product.category),
                    backgroundColor: colors.secondaryContainer,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    product.name,
                    style: Theme.of(context)
                        .textTheme.headlineMedium
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '₱${product.price.toStringAsFixed(2)}',
                    style: Theme.of(context)
                        .textTheme.headlineSmall
                        ?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Product Description',
                    style: Theme.of(context)
                        .textTheme.titleLarge
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    product.description,
                    style: Theme.of(context)
                        .textTheme.bodyLarge,
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Back to Catalog'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}