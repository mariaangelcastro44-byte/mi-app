class Evaluacion {
  final int id;
  final String uuid;
  final String nombre;
  final int codigo;
  final double porcentaje;
  final String fecha;

  Evaluacion({
    required this.id,
    required this.uuid,
    required this.nombre,
    required this.codigo,
    required this.porcentaje,
    required this.fecha,
  });

  factory Evaluacion.fromJson(Map<String, dynamic> json) {
    return Evaluacion(
      id: (json["EVA_ID"] is int
          ? json["EVA_ID"]
          : int.parse(json["EVA_ID"].toString())),
      uuid: json["EVA_UUID"] ?? '',
      nombre: json["EVA_NOMBRE"] ?? '',
      codigo: (json["EVA_CODIGO"] is int
          ? json["EVA_CODIGO"]
          : int.parse(json["EVA_CODIGO"].toString())),
      porcentaje: (json["EVA_PORCENTAJE"] is double
          ? json["EVA_PORCENTAJE"]
          : double.parse(json["EVA_PORCENTAJE"].toString())),
      fecha: json["EVA_FECHA"]?.toString() ?? '',
    );
  }
}
