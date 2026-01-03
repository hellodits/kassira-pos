import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        actions: [
          IconButton(icon: const Icon(Icons.date_range), onPressed: () {}),
          IconButton(icon: const Icon(Icons.download), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sales Overview', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildMetric('Today', 'Rp 2.450.000', AppColors.success)),
                      Expanded(child: _buildMetric('This Week', 'Rp 15.200.000', AppColors.info)),
                      Expanded(child: _buildMetric('This Month', 'Rp 58.900.000', AppColors.primary)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Transactions', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  ...List.generate(10, (i) => _buildTransactionItem(i + 1, 150000 + (i * 25000), '2024-12-0${(i % 9) + 1}')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildTransactionItem(int id, int amount, String date) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.receipt, size: 20, color: AppColors.primary),
      ),
      title: Text('Transaction #$id'),
      subtitle: Text(date),
      trailing: Text('Rp $amount', style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
