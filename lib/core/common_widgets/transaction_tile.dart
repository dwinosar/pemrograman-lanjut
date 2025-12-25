import 'package:flutter/material.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final String category;
  final String date;
  final double amount;
  final bool isExpense;
  final VoidCallback? onTap;

  const TransactionTile({
    super.key,
    required this.title,
    required this.category,
    required this.date,
    required this.amount,
    required this.isExpense,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isExpense ? Colors.red : Colors.green;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        title: Text(title),
        subtitle: Text('$category • $date'),
        trailing: Text(
          '${isExpense ? '- ' : '+ '}Rp ${amount.toStringAsFixed(0)}',
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
        onTap: onTap,
      ),
    );
  }
}
