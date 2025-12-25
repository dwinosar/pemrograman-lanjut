import 'package:flutter/material.dart';

class TransactionFormPage extends StatefulWidget {
  const TransactionFormPage({super.key});

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  String _type = 'expense'; // 'income' atau 'expense'
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _category = 'Makan & Minum';

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _saveDummy() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Transaksi tersimpan (dummy, belum ke database)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tipe Transaksi'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Pengeluaran'),
                    value: 'expense',
                    groupValue: _type,
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _type = value;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Pemasukan'),
                    value: 'income',
                    groupValue: _type,
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _type = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            const Text('Nominal (Rp)'),
            const SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Contoh: 50000',
              ),
            ),
            const SizedBox(height: 16),

            const Text('Kategori'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _category,
              items: const [
                DropdownMenuItem(
                  value: 'Makan & Minum',
                  child: Text('Makan & Minum'),
                ),
                DropdownMenuItem(value: 'Transport', child: Text('Transport')),
                DropdownMenuItem(value: 'Belanja', child: Text('Belanja')),
                DropdownMenuItem(value: 'Lainnya', child: Text('Lainnya')),
              ],
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _category = value;
                });
              },
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            const SizedBox(height: 16),
            const Text('Catatan'),
            const SizedBox(height: 8),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Contoh: makan siang dengan teman',
              ),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveDummy,
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
