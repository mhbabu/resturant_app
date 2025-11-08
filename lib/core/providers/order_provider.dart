import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../services/local_data_service.dart';
import '../sockets/socket_service.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];
  final LocalDataService _localDataService = LocalDataService();

  List<OrderModel> get orders => _orders;

  /// Add order locally and emit to socket
  void addOrder(OrderModel order, SocketService socket) {
    _orders.add(order);
    socket.emitNewOrder(order);
    notifyListeners();
  }

  /// Update order status
  void updateOrderStatus(String orderId, String status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index].status = status;
      notifyListeners();
    }
  }

  /// Get orders by table
  List<OrderModel> getOrdersByTable(int tableId) {
    return _orders.where((o) => o.tableId == tableId).toList();
  }
}
