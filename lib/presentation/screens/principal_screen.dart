import 'package:flutter/material.dart';

import '../../routes/app_routes.dart';

class PrincipalScreen extends StatelessWidget {
  const PrincipalScreen({super.key});

  Widget boton(BuildContext context, String texto, String ruta) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => Navigator.pushNamed(context, ruta),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2EAFF),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Color(0xFF8A3FFC),
                    size: 15,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    texto,
                    style: const TextStyle(
                      color: Color(0xFF5C4A96),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFB2AABD),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF4A3A67),
        title: const Text(
          "Menú Principal",
          style: TextStyle(
            color: Color(0xFF4A3A67),
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF8A3FFC)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFFEDE7F3),
              child: Icon(Icons.person_rounded,
                  color: Color(0xFF5F4B78), size: 20),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE8E4EC)),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF9B5DE5), Color(0xFF7A2FCA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8A3FFC).withValues(alpha: 0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "¡Hola de nuevo!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Sistema Integrado de Gestión Académica",
                    style: TextStyle(
                      color: Color(0xFFF2EFFF),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Buscar módulo, acción o registro...",
                  hintStyle: TextStyle(color: Color(0xFFAAA4B2), fontSize: 13),
                  prefixIcon: Icon(Icons.search_rounded,
                      color: Color(0xFF777080)),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 18),
            _tituloSeccion("Gestión de Usuarios y Personas"),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F6FB),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  boton(context, "Registrar Persona", AppRoutes.personas),
                  boton(context, "Registrar Aprendiz", AppRoutes.aprendiz),
                  boton(context, "Registrar Instructor", AppRoutes.instructor),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _tituloSeccion("Gestión Académica y Cursos"),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F6FB),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  boton(context, "Registrar Curso", AppRoutes.cursos),
                  boton(context, "Registrar Matrícula", AppRoutes.matricula),
                  boton(context, "Asignar Instructor a Curso", AppRoutes.imparte),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _tituloSeccion("Calificaciones y Evaluación"),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F6FB),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  boton(context, "Registrar Evaluación", AppRoutes.evaluacion),
                  boton(context, "Registrar Nota", AppRoutes.matEva),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF8A3FFC),
        unselectedItemColor: const Color(0xFF8E8996),
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: "Navegar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: "Académico",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: "Institución",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: "Perfil",
          ),
        ],
      ),
    );
  }

  Widget _tituloSeccion(String titulo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        titulo,
        style: const TextStyle(
          color: Color(0xFF7B42C7),
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
