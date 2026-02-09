
import 'package:flutter/material.dart';

import '../../models/invoice_model.dart';

class InvoiceScreen extends StatelessWidget {
  final InvoiceModel invoice;

  const InvoiceScreen({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Invoice #INV-XXXXX',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Issued: ${invoice.issueDate.toDate().toLocal().toString().split(' ')[0]}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const Divider(height: 30),
            const Text(
              'Bill To:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Customer Name'), // Placeholder
            const Text('customer@email.com'), // Placeholder
            const SizedBox(height: 20),
            DataTable(
              columns: const [
                DataColumn(label: Text('Service')),
                DataColumn(label: Text('Total')),
              ],
              rows: [
                DataRow(
                  cells: [
                    DataCell(Text(invoice.serviceName)),
                    DataCell(Text('\$${invoice.totalAmount.toStringAsFixed(2)}')),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download PDF'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
