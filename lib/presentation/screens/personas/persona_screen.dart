import 'package:flutter/material.dart';

import '../../../core/services/persona_service.dart';

class PersonaRegistroScreen extends StatefulWidget {
  const PersonaRegistroScreen({super.key});

  @override
  State<PersonaRegistroScreen> createState() => _PersonaRegistroScreenState();
}

class _PersonaRegistroScreenState extends State<PersonaRegistroScreen> {
  TextEditingController cPriNombre = TextEditingController();
  TextEditingController cSegNombre = TextEditingController();
  TextEditingController cPriApellido = TextEditingController();
  TextEditingController cSegApellido = TextEditingController();
  TextEditingController cDocumento = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await personaService.registrar({
        "pri_nombre": cPriNombre.text,
        "seg_nombre": cSegNombre.text,
        "pri_apellido": cPriApellido.text,
        "seg_apellido": cSegApellido.text,
        "documento": int.parse(cDocumento.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar usuario: $e");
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
          "Nuevo Registro",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        iconTheme: const IconThemeData(color: primaryColor),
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
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person_add_alt_1_rounded,
                          color: primaryColor, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "Nuevo Registro",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Ingrese los datos personales y el documento oficial para vincular la persona al expediente institucional.",
                    style: TextStyle(
                      color: Color(0xFF777386),
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Paso 1 de 1: Identificación",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Obligatorios marcados con *",
                        style: TextStyle(
                          color: Color(0xFF777386),
                          fontSize: 10,
                        ),
                      ),
                    ],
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
                children: [
            TextField(
              controller: cPriNombre,
              decoration: _decoracionCampo(
                "Primer Nombre *",
                Icons.badge_outlined,
                primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cSegNombre,
              decoration: _decoracionCampo(
                "Segundo Nombre",
                Icons.person_outline_rounded,
                primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cPriApellido,
              decoration: _decoracionCampo(
                "Primer Apellido *",
                Icons.groups_outlined,
                primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cSegApellido,
              decoration: _decoracionCampo(
                "Segundo Apellido",
                Icons.groups_outlined,
                primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: cDocumento,
              keyboardType: TextInputType.number,
              decoration: _decoracionCampo(
                "Documento de Identificación *",
                Icons.credit_card_rounded,
                primaryColor,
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
                        "Registrar Persona",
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
      String label, IconData icon, Color primaryColor) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      prefixIconColor: primaryColor,
      labelStyle: const TextStyle(color: Color(0xFF777386)),
      filled: true,
      fillColor: const Color(0xFFF9F7FC),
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
