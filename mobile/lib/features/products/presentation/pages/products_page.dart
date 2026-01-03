import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = List.generate(20, (i) => {
      'id': i,
      'name': 'Product ${i + 1}',
      'price': (i + 1) * 15000,
      'stock': 100 - (i * 3),
      'category': i % 2 == 0 ? 'Electronics' : 'Food',
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.image, color: AppColors.textSecondary),
              ),
              title: Text(product['name'].toString()),
              subtitle: Text('${product['category']} • Rp ${product['price']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Stock: ${product['stock']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: (product['stock'] as int) > 50 ? AppColors.stockHigh : (product['stock'] as int) > 20 ? AppColors.stockMedium : AppColors.stockLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      (product['stock'] as int) > 50 ? 'High' : (product['stock'] as int) > 20 ? 'Medium' : 'Low',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ],
              ),
              onTap: () {},
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
