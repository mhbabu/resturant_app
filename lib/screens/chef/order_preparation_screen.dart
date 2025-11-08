import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/order_model.dart';
import '../../core/providers/order_provider.dart';

class OrderPreparationScreen extends StatefulWidget {
  final OrderModel order;

  const OrderPreparationScreen({required this.order});

  @override
  State<OrderPreparationScreen> createState() => _OrderPreparationScreenState();
}

class _OrderPreparationScreenState extends State<OrderPreparationScreen> {
  void _markPrepared(OrderItemModel item) {
    setState(() {
      item.status = 'ready';
    });
  }

  void _finishOrder() {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    widget.order.status = 'ready';
    orderProvider.updateOrderStatus(widget.order.id, 'ready');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final readyCount =
        widget.order.items.where((i) => i.status == 'ready').length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Order Table: ${widget.order.tableId}'),
      ),
      body: ListView.builder(
        itemCount: widget.order.items.length,
        itemBuilder: (context, index) {
          final item = widget.order.items[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text('Qty: ${item.qty} - Status: ${item.status}'),
            trailing: item.status == 'ready'
                ? Icon(Icons.check, color: Colors.green)
                : ElevatedButton(
                    child: Text('Mark Ready'),
                    onPressed: () => _markPrepared(item),
                  ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          child: Text('Finish Order ($readyCount/${widget.order.items.length})'),
          onPressed: readyCount == widget.order.items.length ? _finishOrder : null,
        ),
      ),
    );
  }
}
