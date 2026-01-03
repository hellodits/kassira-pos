import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventory'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(child: _buildStatCard('Total Products', '156', Icons.inventory_2, AppColors.info)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard('Low Stock', '5', Icons.warning_amber, AppColors.error)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Stock Alerts', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          ...List.generate(5, (i) => _buildInventoryItem(context, 'Product ${i + 1}', 10 - i, true)),
          const SizedBox(height: 16),
          Text('All Items', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          ...List.generate(10, (i) => _buildInventoryItem(context, 'Product ${i + 6}', 50 + i, false)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildInventoryItem(BuildContext context, String name, int stock, bool isLowStock) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.inventory, color: AppColors.textSecondary),
        ),
        title: Text(name),
        subtitle: Text('Current stock: $stock units'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLowStock)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Low', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            const SizedBox(width: 8),
            IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
