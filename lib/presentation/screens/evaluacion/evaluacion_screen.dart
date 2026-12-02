import 'package:flutter/material.dart';

import '../../../core/services/evaluacion_service.dart';

class EvaluacionRegistroScreen extends StatefulWidget {
  const EvaluacionRegistroScreen({super.key});

  @override
  State<EvaluacionRegistroScreen> createState() =>
      _EvaluacionRegistroScreenState();
}

class _EvaluacionRegistroScreenState extends State<EvaluacionRegistroScreen> {
  TextEditingController cNombre = TextEditingController();
  TextEditingController cCodigo = TextEditingController();
  TextEditingController cPorcentaje = TextEditingController();
  TextEditingController cFecha = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await evaluacionService.registrar({
        "nombre": cNombre.text,
        "codigo": int.parse(cCodigo.text),
        "porcentaje": int.parse(cPorcentaje.text),
        "fecha": cFecha.text,
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar: $e");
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
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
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
          child: Container(
            height: 1,
            color: const Color(0xFFEAE7F0),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.assignment_rounded,
                    color: primaryColor, size: 22),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Registrar Evaluación",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "Modulo Académico v2.4  ·  Instrumentos de Control",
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
                    color: primaryColor.withValues(alpha: 0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.assignment_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nueva evaluación",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Complete los datos de identificación y porcentaje del instrumento evaluativo.",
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
                    blurRadius: 14,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Tipo de instrumento",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9F7FC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE8E3EE)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.description_outlined,
                            color: primaryColor, size: 20),
                        SizedBox(width: 8),
                        Text(
                          "Parcial",
                          style: TextStyle(
                            color: Color(0xFF39364A),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.check_circle_rounded,
                            color: primaryColor, size: 18),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: cNombre,
                    decoration: InputDecoration(
                      labelText: "Nombre de la Evaluación",
                      prefixIcon: const Icon(Icons.edit_note_rounded),
                      filled: true,
                      fillColor: const Color(0xFFF9F7FC),
                      prefixIconColor: primaryColor,
                      labelStyle: const TextStyle(color: Color(0xFF777386)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE8E3EE)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cCodigo,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Código de Evaluación",
                      prefixIcon: const Icon(Icons.tag_rounded),
                      filled: true,
                      fillColor: const Color(0xFFF9F7FC),
                      prefixIconColor: primaryColor,
                      labelStyle: const TextStyle(color: Color(0xFF777386)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE8E3EE)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cPorcentaje,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Porcentaje / Ponderación",
                      prefixIcon: const Icon(Icons.percent_rounded),
                      filled: true,
                      fillColor: const Color(0xFFF9F7FC),
                      prefixIconColor: primaryColor,
                      labelStyle: const TextStyle(color: Color(0xFF777386)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE8E3EE)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: cFecha,
                    decoration: InputDecoration(
                      labelText: "Fecha límite / Aplicación",
                      prefixIcon: const Icon(Icons.calendar_month_rounded),
                      filled: true,
                      fillColor: const Color(0xFFF9F7FC),
                      prefixIconColor: primaryColor,
                      labelStyle: const TextStyle(color: Color(0xFF777386)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE8E3EE)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  loading
                      ? const CircularProgressIndicator(color: primaryColor)
                      : SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: registrar,
                            icon: const Icon(Icons.save_rounded),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            label: const Text("Registrar Evaluación"),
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
                      child: const Text("←  Cancelar y volver"),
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
                  Icon(Icons.science_outlined,
                      color: primaryColor, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Reglamento de Calificaciones",
                          style: TextStyle(
                            color: Color(0xFF5A426F),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          "La suma de los porcentajes por periodo lectivo debe alcanzar el 100%.",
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
}
