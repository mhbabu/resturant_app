import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';
import '../../config/constants.dart';

class ApiService {
  final String baseUrl;

  ApiService({String? base}) : baseUrl = base ?? Constants.apiBase;

  Future<Map<String, dynamic>> postOrder(OrderModel order) async {
    final url = Uri.parse('$baseUrl/orders');
    final body = json.encode(order.toJson());

    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return json.decode(res.body) as Map<String, dynamic>;
    } else {
      throw Exception('API error ${res.statusCode}: ${res.body}');
    }
  }

  // Add other endpoints like login, fetch menu, fetch tables later
}
