import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/table_model.dart';
import '../../core/models/order_model.dart';
import '../../core/services/local_data_service.dart';
import '../../core/providers/order_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/sockets/socket_service.dart';
import '../../widgets/custom_button.dart';

class WaiterOrderScreen extends StatefulWidget {
  final TableModel table;

  const WaiterOrderScreen({required this.table});

  @override
  State<WaiterOrderScreen> createState() => _WaiterOrderScreenState();
}

class _WaiterOrderScreenState extends State<WaiterOrderScreen> {
  final LocalDataService _dataService = LocalDataService();
  List<Map<String, dynamic>> menuItems = [];
  Map<int, int> selectedQty = {};

  @override
  void initState() {
    super.initState();
    _loadMenu();
  }

  Future<void> _loadMenu() async {
    final data = await _dataService.loadMenuRaw();
    setState(() {
      menuItems = data;
      for (var item in menuItems) {
        selectedQty[item['id']] = 0;
      }
    });
  }

  void _increment(int id) {
    setState(() => selectedQty[id] = (selectedQty[id] ?? 0) + 1);
  }

  void _decrement(int id) {
    setState(() {
      if ((selectedQty[id] ?? 0) > 0) selectedQty[id] = selectedQty[id]! - 1;
    });
  }

  void _sendOrder() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final socket = Provider.of<SocketService>(context, listen: false);

    final selectedItems = menuItems
        .where((m) => (selectedQty[m['id']] ?? 0) > 0)
        .map((m) => {
              'id': m['id'],
              'name': m['name'],
              'price': m['price'],
              'qty': selectedQty[m['id']]
            })
        .toList();

    if (selectedItems.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Select at least 1 item')));
      return;
    }

    final order = await _dataService.createOrderFromSelection(
      tableId: widget.table.id,
      waiterId: auth.user!.id,
      selectedMenuItems: selectedItems,
    );

    orderProvider.addOrder(order, socket);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Order sent!')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order - ${widget.table.name}')),
      body: menuItems.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                final qty = selectedQty[item['id']] ?? 0;
                return ListTile(
                  title: Text(item['name']),
                  subtitle: Text('Price: \$${item['price']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () => _decrement(item['id']),
                      ),
                      Text(qty.toString()),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () => _increment(item['id']),
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: CustomButton(text: 'Send Order', onPressed: _sendOrder),
      ),
    );
  }
}
