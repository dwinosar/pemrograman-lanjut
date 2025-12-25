import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/transaction_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data transaksi dummy
    final transactions = [
      {
        'title': 'Gaji Bulanan',
        'category': 'Pemasukan',
        'date': '01 Des 2025',
        'amount': 5000000.0,
        'type': 'income',
      },
      {
        'title': 'Makan Siang',
        'category': 'Makan & Minum',
        'date': '02 Des 2025',
        'amount': 35000.0,
        'type': 'expense',
      },
      {
        'title': 'Transport Grab',
        'category': 'Transport',
        'date': '02 Des 2025',
        'amount': 18000.0,
        'type': 'expense',
      },
      {
        'title': 'Freelance Project',
        'category': 'Pemasukan',
        'date': '03 Des 2025',
        'amount': 750000.0,
        'type': 'income',
      },
    ];

    // Hitung ringkasan
    final totalIncome = transactions
        .where((t) => t['type'] == 'income')
        .fold<double>(0, (sum, t) => sum + (t['amount'] as double));
    final totalExpense = transactions
        .where((t) => t['type'] == 'expense')
        .fold<double>(0, (sum, t) => sum + (t['amount'] as double));
    final balance = totalIncome - totalExpense;

    final categories = [
      'Semua',
      'Makan & Minum',
      'Transport',
      'Belanja',
      'Lainnya',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Keuangan Pribadi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan saldo
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ringkasan Bulan Ini',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Saldo: Rp ${balance.toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Pemasukan'),
                            Text('Rp ${totalIncome.toStringAsFixed(0)}'),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Pengeluaran'),
                            Text('Rp ${totalExpense.toStringAsFixed(0)}'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Kategori (horizontal)
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return Chip(label: Text(categories[index]));
                },
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Transaksi Terbaru',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),

            // List transaksi
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final t = transactions[index];
                  return TransactionTile(
                    title: t['title'] as String,
                    category: t['category'] as String,
                    date: t['date'] as String,
                    amount: t['amount'] as double,
                    isExpense: t['type'] == 'expense',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Detail: ${t['title']} - Rp ${t['amount']}',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // nanti akan diarahkan ke form transaksi
          // sementara hanya SnackBar
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Nanti dihubungkan ke form tambah transaksi'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
