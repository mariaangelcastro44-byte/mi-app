class MatEva {
  final int id;
  final String uuid;
  final double nota;
  final int evaId;
  final int matId;

  MatEva({
    required this.id,
    required this.uuid,
    required this.nota,
    required this.evaId,
    required this.matId,
  });

  factory MatEva.fromJson(Map<String, dynamic> json) {
    return MatEva(
      id: (json["MATE_ID"] is int
          ? json["MATE_ID"]
          : int.parse(json["MATE_ID"].toString())),
      uuid: json["MATE_UUID"] ?? '',
      nota: (json["MATE_NOTA"] is double
          ? json["MATE_NOTA"]
          : double.parse(json["MATE_NOTA"].toString())),
      evaId: (json["MATE_EVA_ID"] is int
          ? json["MATE_EVA_ID"]
          : int.parse(json["MATE_EVA_ID"].toString())),
      matId: (json["MATE_MAT_ID"] is int
          ? json["MATE_MAT_ID"]
          : int.parse(json["MATE_MAT_ID"].toString())),
    );
  }
}
