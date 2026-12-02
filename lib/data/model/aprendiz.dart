class Aprendiz {
  final int id;
  final String uuid;
  final String fechaNacimiento;
  final int perId;

  Aprendiz({
    required this.id,
    required this.uuid,
    required this.fechaNacimiento,
    required this.perId,
  });

  factory Aprendiz.fromJson(Map<String, dynamic> json) {
    return Aprendiz(
      id: (json["APR_ID"] is int
          ? json["APR_ID"]
          : int.parse(json["APR_ID"].toString())),
      uuid: json["APR_UUID"] ?? '',
      fechaNacimiento: json["APR_FECHA_NAC"]?.toString() ?? '',
      perId: (json["APR_PER_ID"] is int
          ? json["APR_PER_ID"]
          : int.parse(json["APR_PER_ID"].toString())),
    );
  }
}
