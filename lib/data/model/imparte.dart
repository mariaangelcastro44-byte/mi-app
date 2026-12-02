class Imparte {
  final int id;
  final String uuid;
  final String rol;
  final String fechaAsignacion;
  final dynamic curId;
  final dynamic insId;

  Imparte({
    required this.id,
    required this.uuid,
    required this.rol,
    required this.fechaAsignacion,
    required this.curId,
    required this.insId,
  });

  factory Imparte.fromJson(Map<String, dynamic> json) {
    return Imparte(
      id: (json["IMP_ID"] is int
          ? json["IMP_ID"]
          : int.parse(json["IMP_ID"].toString())),
      uuid: json["IMP_UUID"] ?? '',
      rol: json["IMP_ROL"] ?? '',
      fechaAsignacion: json["IMP_FECHA_ASIGNACION"]?.toString() ?? '',
      curId: (json["IMP_CUR_ID"] is int
          ? json["IMP_CUR_ID"]
          : int.parse(json["IMP_CUR_ID"].toString())),
      insId: (json["IMP_INS_ID"] is int
          ? json["IMP_INS_ID"]
          : int.parse(json["IMP_INS_ID"].toString())),
    );
  }
}
