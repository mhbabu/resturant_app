import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/table_provider.dart';
import '../../core/providers/order_provider.dart';
import '../../core/providers/auth_provider.dart';
import 'waiter_order_screen.dart';
import '../../widgets/custom_button.dart';

class WaiterDashboard extends StatefulWidget {
  @override
  State<WaiterDashboard> createState() => _WaiterDashboardState();
}

class _WaiterDashboardState extends State<WaiterDashboard> {
  @override
  void initState() {
    super.initState();
    final tableProvider = Provider.of<TableProvider>(context, listen: false);
    tableProvider.loadTables();
  }

  @override
  Widget build(BuildContext context) {
    final tableProvider = Provider.of<TableProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Waiter Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: tableProvider.tables.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: tableProvider.tables.length,
              itemBuilder: (context, index) {
                final table = tableProvider.tables[index];
                return Card(
                  child: ListTile(
                    title: Text('${table.name} (${table.status})'),
                    subtitle: Text('Capacity: ${table.capacity}'),
                    trailing: CustomButton(
                      text: 'Open',
                      onPressed: table.status == 'occupied'
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => WaiterOrderScreen(table: table),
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
