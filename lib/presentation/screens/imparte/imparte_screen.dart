import 'package:flutter/material.dart';

import '../../../core/services/imparte_service.dart';

class ImparteRegistroScreen extends StatefulWidget {
  const ImparteRegistroScreen({super.key});

  @override
  State<ImparteRegistroScreen> createState() => _ImparteRegistroScreenState();
}

class _ImparteRegistroScreenState extends State<ImparteRegistroScreen> {
  TextEditingController cRol = TextEditingController();
  TextEditingController cFechaAsignacion = TextEditingController();
  TextEditingController cCurId = TextEditingController();
  TextEditingController cInsId = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await imparteService.registrar({
        "rol": cRol.text,
        "fecha_asignacion":
            cFechaAsignacion.text, // Formato esperado: YYYY-MM-DD
        "cur_id": int.parse(cCurId.text),
        "ins_id": int.parse(cInsId.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar la asignación: $e");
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
          "Portal Académico",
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
                        "Asignar Docente a Curso",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "Vinculación docente y activa del curso",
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
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFB06AF4), Color(0xFF8E38FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.16),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.assignment_ind_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nueva asignación",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Complete los datos de vinculación",
                          style: TextStyle(
                            color: Color(0xFFF0E7FF),
                            fontSize: 12,
                          ),
                        ),
                      ],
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
                    "Datos de asignación",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cRol,
                    maxLength: 45,
                    decoration: _decoracionCampo(
                      "Rol (ej. Titular)",
                      Icons.badge_outlined,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cFechaAsignacion,
                    decoration: _decoracionCampo(
                      "Fecha de Asignación (YYYY-MM-DD)",
                      Icons.calendar_month_rounded,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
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
                  TextField(
                    controller: cInsId,
                    keyboardType: TextInputType.number,
                    decoration: _decoracionCampo(
                      "ID Instructor (INS_ID)",
                      Icons.person_outline_rounded,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(height: 24),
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
                              "Registrar Asignación",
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
                    Icons.rule_folder_outlined,
                    color: primaryColor,
                    size: 20,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Reglamento Académico de Carga",
                          style: TextStyle(
                            color: Color(0xFF5A426F),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          "La asignación docente genera compromiso de enseñanza.",
                          style: TextStyle(
                            color: Color(0xFF777386),
                            fontSize: 11,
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
