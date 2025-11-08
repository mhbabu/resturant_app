class OrderItemModel {
  final int menuItemId;
  final String name;
  int qty;
  final double price;
  String status;

  OrderItemModel({
    required this.menuItemId,
    required this.name,
    required this.qty,
    required this.price,
    this.status = 'pending',
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) => OrderItemModel(
        menuItemId: json['menuItemId'],
        name: json['name'],
        qty: json['qty'] ?? 1,
        price: (json['price'] as num).toDouble(),
        status: json['status'] ?? 'pending',
      );

  Map<String, dynamic> toJson() => {
        'menuItemId': menuItemId,
        'name': name,
        'qty': qty,
        'price': price,
        'status': status,
      };
}

class OrderModel {
  final String id;
  final int tableId;
  final String waiterId;
  final DateTime createdAt;
  String status;
  List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.tableId,
    required this.waiterId,
    required this.createdAt,
    this.status = 'draft',
    required this.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
        id: json['id'].toString(),
        tableId: json['tableId'],
        waiterId: json['waiterId'].toString(),
        createdAt: DateTime.parse(json['createdAt']),
        status: json['status'] ?? 'draft',
        items: (json['items'] as List)
            .map((e) => OrderItemModel.fromJson(e))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'tableId': tableId,
        'waiterId': waiterId,
        'createdAt': createdAt.toIso8601String(),
        'status': status,
        'items': items.map((e) => e.toJson()).toList(),
      };

  double get total => items.fold(0, (sum, i) => sum + i.price * i.qty);
}
