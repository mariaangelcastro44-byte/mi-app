import 'package:flutter/material.dart';

import '../presentation/screens/principal_screen.dart';
import '../presentation/screens/personas/persona_screen.dart';
import '../presentation/screens/cursos/curso_screen.dart';
import '../presentation/screens/evaluacion/evaluacion_screen.dart';
import '../presentation/screens/aprendiz/aprendiz_screen.dart';
import '../presentation/screens/matricula/matricula_screen.dart';
import '../presentation/screens/instructor/instructor_screen.dart';
import '../presentation/screens/mat_eva/mat_eva_screen.dart';
import '../presentation/screens/imparte/imparte_screen.dart';

//class AppRoutes {
//static const home = '/';
//static const registroUsuarios = '/registro';

class AppRoutes {
  static const home = '/';
  static const aprendiz = '/aprendiz';
  static const matricula = '/matricula';
  static const instructor = '/instructor';
  static const matEva = '/mat_eva';
  static const imparte = '/imparte';
  static const personas = '/persona';
  static const evaluacion = '/evaluacion';
  static const cursos = '/curso';

  //static Map<String, WidgetBuilder> routes = {
  //home: (_) => const ImparteRegistroScreen(),
  // registroUsuarios: (_) => const RegistroScreen(),
  //};
  //}

  static Map<String, WidgetBuilder> routes = {
    home: (_) => PrincipalScreen(),
    aprendiz: (_) => const AprendizRegistroScreen(),
    matricula: (_) => const MatriculaRegistroScreen(),
    instructor: (_) => const InstructorRegistroScreen(),
    matEva: (_) => const MatEvaRegistroScreen(),
    imparte: (_) => const ImparteRegistroScreen(),
    personas: (_) => const PersonaRegistroScreen(),
    evaluacion: (_) => const EvaluacionRegistroScreen(),
    cursos: (_) => const CursoRegistroScreen(),
  };
}
