import 'package:flutter/foundation.dart';
import '../models/table_model.dart';
import '../services/local_data_service.dart';

class TableProvider extends ChangeNotifier {
  List<TableModel> _tables = [];
  final LocalDataService _localDataService = LocalDataService();

  List<TableModel> get tables => _tables;

  /// Load tables from local JSON
  Future<void> loadTables() async {
    _tables = await _localDataService.loadTables();
    notifyListeners();
  }

  /// Update table status
  void updateTableStatus(int tableId, String status) {
    final index = _tables.indexWhere((t) => t.id == tableId);
    if (index != -1) {
      _tables[index].status = status;
      notifyListeners();
    }
  }

  TableModel? getTableById(int id) {
    return _tables.firstWhere((t) => t.id == id, orElse: () => TableModel(id: id, name: 'T$id', capacity: 4));
  }
}
