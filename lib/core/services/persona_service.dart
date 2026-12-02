import 'dart:convert';

import '../../core/config/ruta.dart';
import '../../core/services/api_service.dart';

class personaService {
  static Future<String> registrar(Map<String, dynamic> data) async {
    print(data);
    final r = await ApiService.post("${Ruta.baseUrl}personas/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> editar(Map<String, dynamic> data) async {
    final r = await ApiService.post("${Ruta.baseUrl}personas/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> eliminar(int id) async {
    final r = await ApiService.delete("${Ruta.baseUrl}personas/$id");
    final res = json.decode(r.body);
    return res["respuesta"];
  }
}
