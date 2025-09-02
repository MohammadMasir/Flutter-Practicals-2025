
// import 'package:flutter/material.dart';

// class Register extends StatefulWidget {
//   final List<Map<String, String>> credentials;
//   const Register({super.key, required this.credentials});

//   @override
//   State<Register> createState() => _RegisterState();
// }

// class _RegisterState extends State<Register> {
//   final TextEditingController usernam = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   final TextEditingController confirmPass = TextEditingController();

//   bool isButtonEnabled = false;

//   void _validateForm() {
//     if (password.text.trim() == confirmPass.text.trim()) {
//       setState(() {
//         isButtonEnabled =
//             usernam.text.trim().isNotEmpty && password.text.trim().isNotEmpty;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Password should match with confirm password")),
//       );
//       isButtonEnabled = false;
//     }
//   }

//   void _submitData(String name, String pass) {
//     setState(() {
//       widget.credentials.add({'username': name, 'password': pass});
//       print("Registered users: ${widget.credentials}");
//       usernam.clear();
//       password.clear();
//       confirmPass.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Register")),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: usernam,
//               decoration: InputDecoration(
//                   border: OutlineInputBorder(), labelText: "Enter Name"),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               controller: password,
//               obscureText: true,
//               decoration: InputDecoration(
//                   border: OutlineInputBorder(), labelText: "Enter Password"),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               controller: confirmPass,
//               obscureText: true,
//               decoration: InputDecoration(
//                   border: OutlineInputBorder(), labelText: "Confirm Password"),
//             ),
//             SizedBox(height: 40),
//             ElevatedButton(
//               onPressed: () {
//                 _validateForm();
//                 if (isButtonEnabled) {
//                   _submitData(usernam.text.trim(), password.text.trim());
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           // ScreenA(credentials: widget.credentials),
//                     ),
//                   );
//                 }
//               },
//               child: Text("Submit"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
