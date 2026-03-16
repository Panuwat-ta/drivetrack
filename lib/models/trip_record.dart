class TripRecord {
  final int? id;
  final DateTime date;
  final double distance;
  final String purpose;
  final double expense;
  final int vehicleTypeId;
  final String? notes;
  final DateTime createdAt;

  TripRecord({
    this.id,
    required this.date,
    required this.distance,
    required this.purpose,
    required this.expense,
    required this.vehicleTypeId,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.millisecondsSinceEpoch,
      'distance': distance,
      'purpose': purpose,
      'expense': expense,
      'vehicle_type_id': vehicleTypeId,
      'notes': notes,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  factory TripRecord.fromMap(Map<String, dynamic> map) {
    return TripRecord(
      id: map['id'],
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      distance: map['distance'].toDouble(),
      purpose: map['purpose'],
      expense: map['expense'].toDouble(),
      vehicleTypeId: map['vehicle_type_id'],
      notes: map['notes'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at']),
    );
  }

  TripRecord copyWith({
    int? id,
    DateTime? date,
    double? distance,
    String? purpose,
    double? expense,
    int? vehicleTypeId,
    String? notes,
    DateTime? createdAt,
  }) {
    return TripRecord(
      id: id ?? this.id,
      date: date ?? this.date,
      distance: distance ?? this.distance,
      purpose: purpose ?? this.purpose,
      expense: expense ?? this.expense,
      vehicleTypeId: vehicleTypeId ?? this.vehicleTypeId,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
