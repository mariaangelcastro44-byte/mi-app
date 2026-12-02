// import 'package:flutter/material.dart';

// import '../../core/services/persona_service.dart';

// class PersonaRegistroScreen extends StatefulWidget {
//   const PersonaRegistroScreen({super.key});

//   @override
//   State<PersonaRegistroScreen> createState() => _PersonaRegistroScreenState();
// }

// class _PersonaRegistroScreenState extends State<PersonaRegistroScreen> {
//   late TextEditingController cPriNombre;
//   late TextEditingController cSegNombre;
//   late TextEditingController cPriApellido;
//   late TextEditingController cSegApellido;
//   late TextEditingController cDocumento;

//   String genero = "Masculino";
//   String rol = "Admin";

//   bool loading = false;

//   void registrar() async {
//     setState(() => loading = true);

//     try {
//       final resp = await personaService.registrar({
//         "pri_nombre": cPriNombre.text,
//         "seg_nombre": cSegNombre.text,
//         "pri_apellido": cPriApellido.text,
//         "seg_apellido": cSegApellido.text,
//         "documento": int.parse(cDocumento.text),
//       });

//       mostrarMensaje(resp);
//     } catch (e) {
//       mostrarMensaje("Error al registrar");
//     }

//     setState(() => loading = false);
//   }

//   void mostrarMensaje(String msg) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Mensaje"),
//         content: Text(msg),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context)
//                   .pushNamedAndRemoveUntil('/', (route) => false);
//             },
//             child: const Text("OK"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Registrar Usuario")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: cPriNombre,
//               decoration: const InputDecoration(labelText: "Primer Nombre"),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: cSegNombre,
//               decoration: const InputDecoration(labelText: "Segundo Nombre"),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: cPriApellido,
//               decoration: const InputDecoration(labelText: "Primer Apellido"),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: cSegApellido,
//               decoration: const InputDecoration(labelText: "Segundo Apellido"),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: cDocumento,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(labelText: "Documento"),
//             ),
//             const SizedBox(height: 24),

//             loading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//                     onPressed: registrar,
//                     child: const Text("Registrar"),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }
