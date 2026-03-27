import 'package:flutter/material.dart';
import 'package:savvy/app/theme.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedMethod;

  final List<Map<String, dynamic>> _paymentMethods = [
    {'id': 'card', 'name': 'Credit/Debit Card', 'icon': Icons.payment, 'color': Colors.blue},
    {'id': 'cash', 'name': 'Cash Payment', 'icon': Icons.money, 'color': Colors.green},
    {'id': 'wallet', 'name': 'Mobile Wallet', 'icon': Icons.account_balance_wallet, 'color': Colors.orange},
    {'id': 'contactless', 'name': 'Contactless / NFC', 'icon': Icons.contactless, 'color': Colors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Payment Options'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Total Amount Display
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.1)),
              ),
              child: const Column(
                children: [
                  Text(
                    'Balance Due',
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '\$45.50',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Text(
              'Select Payment Method',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),

            // Payment Grid
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.3,
                ),
                itemCount: _paymentMethods.length,
                itemBuilder: (context, index) {
                  final method = _paymentMethods[index];
                  final isSelected = _selectedMethod == method['id'];
                  return _PaymentOptionCard(
                    method: method,
                    isSelected: isSelected,
                    onTap: () => setState(() => _selectedMethod = method['id']),
                  );
                },
              ),
            ),

            // Action Buttons
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _selectedMethod == null
                  ? null
                  : () => Navigator.pushNamed(context, '/success'),
              child: const Text('COMPLETE TRANSACTION'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel and Go Back',
                style: TextStyle(color: AppTheme.errorRed),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOptionCard extends StatelessWidget {
  final Map<String, dynamic> method;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOptionCard({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppTheme.primaryBlue : Colors.black12,
              width: isSelected ? 3 : 1,
            ),
            color: isSelected ? AppTheme.primaryBlue.withOpacity(0.05) : Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                method['icon'],
                size: 36,
                color: isSelected ? AppTheme.primaryBlue : method['color'],
              ),
              const SizedBox(height: 12),
              Text(
                method['name'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isSelected ? AppTheme.primaryBlue : Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
