import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/order_provider.dart';
import 'billing_screen.dart';

class CashierDashboard extends StatefulWidget {
  @override
  State<CashierDashboard> createState() => _CashierDashboardState();
}

class _CashierDashboardState extends State<CashierDashboard> {
  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final readyOrders =
        orderProvider.orders.where((o) => o.status == 'ready').toList();

    return Scaffold(
      appBar: AppBar(title: Text('Cashier Dashboard')),
      body: readyOrders.isEmpty
          ? Center(child: Text('No ready orders to bill'))
          : ListView.builder(
              itemCount: readyOrders.length,
              itemBuilder: (context, index) {
                final order = readyOrders[index];
                final total = order.items.fold<double>(
                    0, (sum, item) => sum + (item.price * item.qty));
                return Card(
                  child: ListTile(
                    title: Text('Table: ${order.tableId}'),
                    subtitle: Text('Items: ${order.items.length}'),
                    trailing: Text('\$${total.toStringAsFixed(2)}'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BillingScreen(order: order),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
