import 'package:flutter/material.dart';
import 'package:savvy/app/theme.dart';

class RefundScreen extends StatefulWidget {
  const RefundScreen({super.key});

  @override
  State<RefundScreen> createState() => _RefundScreenState();
}

class _RefundScreenState extends State<RefundScreen> {
  final _idController = TextEditingController();
  final List<Map<String, dynamic>> _itemsToRefund = [
    {'name': 'Latte', 'price': 4.50, 'quantity': 2, 'isSelected': false},
    {'name': 'Muffin', 'price': 3.00, 'quantity': 1, 'isSelected': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Refund Transaction')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Transaction ID Input
            Text(
              'Search Transaction',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                hintText: 'Enter Transaction ID or Receipt No.',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('FIND TRANSACTION'),
            ),
            const SizedBox(height: 48),

            // Select Items Section
            Text(
              'Select Items to Refund',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                children: _itemsToRefund.map((item) {
                  return CheckboxListTile(
                    value: item['isSelected'],
                    onChanged: (val) => setState(() => item['isSelected'] = val),
                    title: Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${item['quantity']}x @ \$${item['price'].toStringAsFixed(2)}'),
                    activeColor: AppTheme.errorRed,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 48),

            // Refund Reason
            Text(
              'Refund Reason',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter reason for refund...',
                prefixIcon: Icon(Icons.message_outlined),
              ),
            ),
            const SizedBox(height: 60),

            // Process Refund Action
            ElevatedButton(
              onPressed: _itemsToRefund.any((item) => item['isSelected'])
                  ? () => _showConfirmation()
                  : null,
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorRed),
              child: const Text('PROCESS REFUND'),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Refund?'),
        content: const Text('This action cannot be undone. The amount will be credited back to the original payment method.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorRed,
              minimumSize: const Size(120, 48),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Refund processed successfully!'),
                  backgroundColor: AppTheme.successGreen,
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('PROCESS'),
          ),
        ],
      ),
    );
  }
}
