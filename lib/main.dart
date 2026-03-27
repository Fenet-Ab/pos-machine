import 'package:flutter/material.dart';
import 'package:savvy/app/theme.dart';
import 'package:savvy/screens/login/login_screen.dart';
import 'package:savvy/screens/dashboard/dashboard_screen.dart';
import 'package:savvy/screens/sales/sales_screen.dart';
import 'package:savvy/screens/payment/payment_screen.dart';
import 'package:savvy/screens/success/success_screen.dart';
import 'package:savvy/screens/refund/refund_screen.dart';
import 'package:savvy/screens/reports/reports_screen.dart';
import 'package:savvy/screens/history/history_screen.dart';
import 'package:savvy/screens/settings/settings_screen.dart';
import 'package:savvy/screens/users/user_management_screen.dart';

void main() {
  runApp(const SavvyPOSApp());
}

class SavvyPOSApp extends StatelessWidget {
  const SavvyPOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Savvy POS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/sales': (context) => const SalesScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/success': (context) => const SuccessScreen(),
        '/refund': (context) => const RefundScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/users': (context) => const UserManagementScreen(),
      },
    );
  }
}
