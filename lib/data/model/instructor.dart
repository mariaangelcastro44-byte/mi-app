class Instructor {
  final int id;
  final String uuid;
  final String especialidad;
  final int perId;

  Instructor({
    required this.id,
    required this.uuid,
    required this.especialidad,
    required this.perId,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      id: (json["INS_ID"] is int
          ? json["INS_ID"]
          : int.parse(json["INS_ID"].toString())),
      uuid: json["INS_UUID"] ?? '',
      especialidad: json["INS_ESPECIALIDAD"] ?? '',
      perId: (json["INS_PER_ID"] is int
          ? json["INS_PER_ID"]
          : int.parse(json["INS_PER_ID"].toString())),
    );
  }
}
