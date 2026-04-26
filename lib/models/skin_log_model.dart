class SkinLog {
  final int? id;
  final String date;
  final int hydrationLevel;
  final int acneLevel;
  final int overallRating;
  final String notes;

  SkinLog({
    this.id,
    required this.date,
    required this.hydrationLevel,
    required this.acneLevel,
    required this.overallRating,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'date': date,
      'hydrationLevel': hydrationLevel,
      'acneLevel': acneLevel,
      'overallRating': overallRating,
      'notes': notes,
    };
  }

  factory SkinLog.fromMap(Map<String, dynamic> map) {
    return SkinLog(
      id: map['id'] as int?,
      date: map['date'] as String,
      hydrationLevel: map['hydrationLevel'] as int,
      acneLevel: map['acneLevel'] as int,
      overallRating: map['overallRating'] as int,
      notes: map['notes'] as String,
    );
  }
}
