class Persona {
  final int id;
  final String uuid;
  final String priNombre;
  final String segNombre;
  final String priApellido;
  final String segApellido;
  final int documento;

  Persona({
    required this.id,
    required this.uuid,
    required this.priNombre,
    required this.segNombre,
    required this.priApellido,
    required this.segApellido,
    required this.documento,
  });

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      id: (json["PER_ID"] is int
          ? json["PER_ID"]
          : int.parse(json["PER_ID"].toString())),
      uuid: json["PER_UUID"] ?? '',
      priNombre: json["PER_PRI_NOMBRE"] ?? '',
      segNombre: json["PER_SEG_NOMBRE"] ?? '',
      priApellido: json["PER_PRI_APELLIDO"] ?? '',
      segApellido: json["PER_SEG_APELLIDO"] ?? '',
      documento: (json["PER_DOCUMENTO"] is int
          ? json["PER_DOCUMENTO"]
          : int.parse(json["PER_DOCUMENTO"].toString())),
    );
  }
}
