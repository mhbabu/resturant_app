import '../models/user_model.dart';
import '../models/table_model.dart';
import '../models/order_model.dart';
import '../utils/json_loader.dart';
import '../../config/constants.dart';

class LocalDataService {
  /// Load all users from local JSON
  Future<List<UserModel>> loadUsers() async {
    final data = await JsonLoader.loadAssetJson(Constants.usersJson) as List;
    return data.map((e) => UserModel.fromJson(e)).toList();
  }

  /// Load all tables from local JSON
  Future<List<TableModel>> loadTables() async {
    final data = await JsonLoader.loadAssetJson(Constants.tablesJson) as List;
    return data.map((e) => TableModel.fromJson(e)).toList();
  }

  /// Load menu from JSON
  Future<List<Map<String, dynamic>>> loadMenuRaw() async {
    final data = await JsonLoader.loadAssetJson(Constants.menuJson) as List;
    return data.cast<Map<String, dynamic>>();
  }

  /// Create order object from selection
  Future<OrderModel> createOrderFromSelection({
    required int tableId,
    required String waiterId,
    required List<Map<String, dynamic>> selectedMenuItems,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final items = selectedMenuItems
        .map((m) => OrderItemModel(
              menuItemId: m['id'] as int,
              name: m['name'] as String,
              qty: (m['qty'] ?? 1) as int,
              price: (m['price'] as num).toDouble(),
            ))
        .toList();

    return OrderModel(
      id: id,
      tableId: tableId,
      waiterId: waiterId,
      createdAt: DateTime.now(),
      status: 'sent',
      items: items,
    );
  }
}
