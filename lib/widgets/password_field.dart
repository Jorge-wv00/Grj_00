// import 'package:flutter/material.dart';

// class PasswordField extends StatefulWidget {
//   final TextEditingController controller;

//   const PasswordField({super.key, required this.controller});

//   @override
//   State<PasswordField> createState() => _PasswordFieldState();
// }

// class _PasswordFieldState extends State<PasswordField> {
//   bool obscure = true;

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: widget.controller,
//       obscureText: obscure,
//       decoration: InputDecoration(
//         labelText: "Contaseña",
//         border: const OutlineInputBorder(),
//         prefixIcon: const Icon(Icons.lock),
//         suffixIcon: IconButton(
//           icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
//           onPressed: () {
//             setState(() {
//               obscure = !obscure;
//             });
//           },
//         ),
//       ),
//     );
//   }
// }