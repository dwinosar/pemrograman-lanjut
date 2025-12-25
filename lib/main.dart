import 'package:flutter/material.dart';
import 'package:myapp/features/home/presentation/transaction_form_page.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Keuangan Pribadi',
      theme: AppTheme.lightTheme,
      home: const TransactionFormPage(),
    );
  }
}
