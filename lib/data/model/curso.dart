class Curso {
  final int id;
  final String uuid;
  final String codigo;
  final String nombre;
  final int duracion;
  final double costo;
  final String descripcion;

  Curso({
    required this.id,
    required this.uuid,
    required this.codigo,
    required this.nombre,
    required this.duracion,
    required this.costo,
    required this.descripcion,
  });

  factory Curso.fromJson(Map<String, dynamic> json) {
    return Curso(
      id: (json["CUR_ID"] is int
          ? json["CUR_ID"]
          : int.parse(json["CUR_ID"].toString())),
      uuid: json["CUR_UUID"] ?? '',
      codigo: json["CUR_CODIGO"]?.toString() ?? '',
      nombre: json["CUR_NOMBRE"] ?? '',
      duracion: (json["CUR_DURACION"] is int
          ? json["CUR_DURACION"]
          : int.parse(json["CUR_DURACION"].toString())),
      costo: (json["CUR_COSTO"] is double
          ? json["CUR_COSTO"]
          : double.parse(json["CUR_COSTO"].toString())),
      descripcion: json["CUR_DESCRIPCION"] ?? '',
    );
  }
}
