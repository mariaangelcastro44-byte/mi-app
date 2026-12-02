import 'package:flutter/material.dart';

import '../../../core/services/matricula_service.dart';

class MatriculaRegistroScreen extends StatefulWidget {
  const MatriculaRegistroScreen({super.key});

  @override
  State<MatriculaRegistroScreen> createState() =>
      _MatriculaRegistroScreenState();
}

class _MatriculaRegistroScreenState extends State<MatriculaRegistroScreen> {
  TextEditingController cEstado = TextEditingController();
  TextEditingController cFechaInscripcion = TextEditingController();
  TextEditingController cAprId = TextEditingController();
  TextEditingController cCurId = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await matriculaService.registrar({
        "estado": cEstado.text,
        "fecha_inscripcion":
            cFechaInscripcion.text, // Formato esperado: YYYY-MM-DD
        "apr_id": int.parse(cAprId.text),
        "cur_id": int.parse(cCurId.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar matrícula: $e");
    }

    setState(() => loading = false);
  }

  void mostrarMensaje(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Mensaje"),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/', (route) => false);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF8E38FF);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF39364A),
        title: const Text(
          "Registrar Matrícula",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
        iconTheme: const IconThemeData(color: primaryColor),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFFEDE7F3),
              child: Icon(
                Icons.person_rounded,
                size: 18,
                color: Color(0xFF5F4B78),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEAE7F0)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.school_rounded, color: primaryColor, size: 22),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Registrar Matrícula",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "Vinculación de aprendiz al programa de formación académica",
                        style: TextStyle(
                          color: Color(0xFF777386),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEDE9F3)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "ID Aprendiz (APR_ID)",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: cAprId,
                    keyboardType: TextInputType.number,
                    decoration: _decoracionCampo(
                      "ID Aprendiz (APR_ID)",
                      Icons.person_search_outlined,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "ID Curso (CUR_ID)",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: cCurId,
                    keyboardType: TextInputType.number,
                    decoration: _decoracionCampo(
                      "ID Curso (CUR_ID)",
                      Icons.menu_book_outlined,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Estado de la Matrícula",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: cEstado,
                    decoration: _decoracionCampo(
                      "Estado (ej. Activa)",
                      Icons.verified_outlined,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Fecha de Inscripción",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: cFechaInscripcion,
                    decoration: _decoracionCampo(
                      "Fecha de Inscripción (YYYY-MM-DD)",
                      Icons.calendar_month_rounded,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  loading
                      ? const Center(
                          child: CircularProgressIndicator(color: primaryColor),
                        )
                      : SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: registrar,
                            icon: const Icon(Icons.person_add_alt_1_rounded),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            label: const Text(
                              "Registrar Matrícula",
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFD52D79),
                        side: const BorderSide(color: Color(0xFFEADDEA)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("×  Cancelar y volver"),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF1E6FA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.folder_shared_outlined,
                    color: primaryColor,
                    size: 20,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Formulario de Matrícula",
                          style: TextStyle(
                            color: Color(0xFF5A426F),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          "Verifique la identidad del aprendiz y el curso antes de completar el registro.",
                          style: TextStyle(
                            color: Color(0xFF777386),
                            fontSize: 11,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: const Color(0xFF8E8996),
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: "Inicio",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: "Registros",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: "Académico",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: "Perfil",
          ),
        ],
      ),
    );
  }

  InputDecoration _decoracionCampo(
    String label,
    IconData icon,
    Color primaryColor,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      prefixIconColor: primaryColor,
      filled: true,
      fillColor: const Color(0xFFF9F7FC),
      labelStyle: const TextStyle(color: Color(0xFF777386)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE8E3EE)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryColor, width: 1.5),
      ),
    );
  }
}
