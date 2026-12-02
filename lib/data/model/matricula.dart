class Matricula {
  final int id;
  final String uuid;
  final String estado;
  final String fechaInscripcion;
  final int aprId;
  final int curId;

  Matricula({
    required this.id,
    required this.uuid,
    required this.estado,
    required this.fechaInscripcion,
    required this.aprId,
    required this.curId,
  });

  factory Matricula.fromJson(Map<String, dynamic> json) {
    return Matricula(
      id: (json["MAT_ID"] is int
          ? json["MAT_ID"]
          : int.parse(json["MAT_ID"].toString())),
      uuid: json["MAT_UUID"] ?? '',
      estado: json["MAT_ESTADO"] ?? '',
      fechaInscripcion: json["MAT_FECHA_INSCRIPCION"]?.toString() ?? '',
      aprId: (json["MAT_APR_ID"] is int
          ? json["MAT_APR_ID"]
          : int.parse(json["MAT_APR_ID"].toString())),
      curId: (json["MAT_CUR_ID"] is int
          ? json["MAT_CUR_ID"]
          : int.parse(json["MAT_CUR_ID"].toString())),
    );
  }
}
