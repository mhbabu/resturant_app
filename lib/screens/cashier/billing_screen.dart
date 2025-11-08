import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/order_model.dart';
import '../../core/providers/order_provider.dart';

class BillingScreen extends StatelessWidget {
  final OrderModel order;

  const BillingScreen({required this.order});

  void _completeBilling(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    orderProvider.updateOrderStatus(order.id, 'billed');
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Billing completed')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final total = order.items.fold<double>(
        0, (sum, item) => sum + (item.price * item.qty));

    return Scaffold(
      appBar: AppBar(title: Text('Billing - Table ${order.tableId}')),
      body: ListView(
        children: [
          ...order.items.map((item) => ListTile(
                title: Text(item.name),
                subtitle: Text('Qty: ${item.qty} - Price: \$${item.price}'),
                trailing: Text('Subtotal: \$${(item.qty * item.price).toStringAsFixed(2)}'),
              )),
          Divider(),
          ListTile(
            title: Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text('\$${total.toStringAsFixed(2)}',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              child: Text('Complete Billing'),
              onPressed: () => _completeBilling(context),
            ),
          ),
        ],
      ),
    );
  }
}
