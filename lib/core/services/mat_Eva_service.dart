import 'dart:convert';

import '../../core/config/ruta.dart';
import '../../core/services/api_service.dart';

class matEvaService {
  static Future<String> registrar(Map<String, dynamic> data) async {
    final r = await ApiService.post("${Ruta.baseUrl}mat_evas/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> editar(Map<String, dynamic> data) async {
    final r = await ApiService.post("${Ruta.baseUrl}mat_evas/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> eliminar(int id) async {
    final r = await ApiService.delete("${Ruta.baseUrl}mat_evas/$id");
    final res = json.decode(r.body);
    return res["respuesta"];
  }
}
