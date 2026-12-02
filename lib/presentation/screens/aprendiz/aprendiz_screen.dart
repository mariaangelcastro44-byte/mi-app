import 'package:flutter/material.dart';

import '../../../core/services/aprendiz_service.dart';

class AprendizRegistroScreen extends StatefulWidget {
  const AprendizRegistroScreen({super.key});

  @override
  State<AprendizRegistroScreen> createState() => _AprendizRegistroScreenState();
}

class _AprendizRegistroScreenState extends State<AprendizRegistroScreen> {
  TextEditingController cFechaNac = TextEditingController();
  TextEditingController cPerId = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await aprendizService.registrar({
        "fecha_nac":
            cFechaNac.text, // Formato esperado por tu API (ej. YYYY-MM-DD)
        "per_id": int.parse(cPerId.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar aprendiz: $e");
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
          "Registrar Aprendiz",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        iconTheme: const IconThemeData(color: primaryColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF9D4FFF), Color(0xFF6F2CCF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.school_rounded, color: Colors.white, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Nuevo Aprendiz",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Complete los datos solicitados",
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
              padding: const EdgeInsets.all(16),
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
                children: [
            TextField(
              controller: cFechaNac,
              decoration: _decoracionCampo(
                "Fecha de Nacimiento (YYYY-MM-DD)",
                Icons.calendar_month_rounded,
                primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cPerId,
              keyboardType: TextInputType.number,
              decoration: _decoracionCampo(
                "ID Persona (PER_ID)",
                Icons.badge_outlined,
                primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            loading
                ? const CircularProgressIndicator(color: primaryColor)
                : SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: registrar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Registrar Aprendiz",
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
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded), label: "Inicio"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded), label: "Registros"),
          BottomNavigationBarItem(
              icon: Icon(Icons.school_outlined), label: "Académico"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded), label: "Perfil"),
        ],
      ),
    );
  }

  InputDecoration _decoracionCampo(
      String label, IconData icon, Color primaryColor) {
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
