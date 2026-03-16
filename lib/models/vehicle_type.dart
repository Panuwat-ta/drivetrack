class VehicleType {
  final int? id;
  final String name;
  final String icon;

  VehicleType({this.id, required this.name, required this.icon});

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'icon': icon};
  }

  factory VehicleType.fromMap(Map<String, dynamic> map) {
    return VehicleType(id: map['id'], name: map['name'], icon: map['icon']);
  }
}
