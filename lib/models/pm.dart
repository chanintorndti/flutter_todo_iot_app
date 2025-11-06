class Pm {
  final String? id;
  final DateTime? created_at;
  final double? pm1;
  final double? pm2;

  Pm({
    this.id,
    this.created_at,
    this.pm1,
    this.pm2,
  });

  factory Pm.fromMap(Map<String, dynamic> map) {
    return Pm(
      id: map['id'],
      created_at: DateTime.parse(map['created_at'] as String),
      pm1: map['pm1'] as double,
      pm2: map['pm2'] as double,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pm1': pm1,
      'pm2': pm2,
    };
  }
}
