class TableModel {
  final int id;
  final String name;
  final int capacity;
  String status; // free, reserved, occupied

  TableModel({
    required this.id,
    required this.name,
    required this.capacity,
    this.status = 'free',
  });

  factory TableModel.fromJson(Map<String, dynamic> json) => TableModel(
        id: json['id'] as int,
        name: json['name'] ?? 'T${json['id']}',
        capacity: json['capacity'] ?? 4,
        status: json['status'] ?? 'free',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'capacity': capacity,
        'status': status,
      };
}
