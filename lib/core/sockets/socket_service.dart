import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../models/order_model.dart';

class SocketService extends ChangeNotifier {
  IO.Socket? _socket;
  bool connected = false;

  void initSocket({String url = 'http://localhost:3000'}) {
    _socket = IO.io(url, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    _socket!.connect();

    _socket!.onConnect((_) {
      connected = true;
      debugPrint('[Socket] connected');
      notifyListeners();
    });

    _socket!.onDisconnect((_) {
      connected = false;
      debugPrint('[Socket] disconnected');
      notifyListeners();
    });

    _socket!.on('new_order', (data) {
      debugPrint('[Socket] new_order -> $data');
      notifyListeners();
    });

    _socket!.on('order_status_updated', (data) {
      debugPrint('[Socket] order_status_updated -> $data');
      notifyListeners();
    });
  }

  void emitNewOrder(OrderModel order) {
    if (_socket != null && connected) {
      _socket!.emit('new_order', order.toJson());
    } else {
      debugPrint('[Socket] Not connected, simulated emit');
      notifyListeners();
    }
  }

  void simulateNewOrder(OrderModel order) {
    debugPrint('[Socket] simulate new order -> ${order.toJson()}');
    notifyListeners();
  }

  @override
  void dispose() {
    _socket?.disconnect();
    _socket?.dispose();
    super.dispose();
  }
}
