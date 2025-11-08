import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/order_provider.dart';
import '../../core/sockets/socket_service.dart';
import 'order_preparation_screen.dart';

class ChefDashboard extends StatefulWidget {
  @override
  State<ChefDashboard> createState() => _ChefDashboardState();
}

class _ChefDashboardState extends State<ChefDashboard> {
  @override
  void initState() {
    super.initState();
    final socket = Provider.of<SocketService>(context, listen: false);

    // Listen for new orders from waiter
    socket.addListener(() {
      setState(() {}); // refresh dashboard on socket changes
    });
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final pendingOrders =
        orderProvider.orders.where((o) => o.status == 'sent').toList();

    return Scaffold(
      appBar: AppBar(title: Text('Chef Dashboard')),
      body: pendingOrders.isEmpty
          ? Center(child: Text('No new orders'))
          : ListView.builder(
              itemCount: pendingOrders.length,
              itemBuilder: (context, index) {
                final order = pendingOrders[index];
                return Card(
                  child: ListTile(
                    title: Text('Table: ${order.tableId}'),
                    subtitle: Text('Items: ${order.items.length}'),
                    trailing: ElevatedButton(
                      child: Text('Prepare'),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                OrderPreparationScreen(order: order),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
