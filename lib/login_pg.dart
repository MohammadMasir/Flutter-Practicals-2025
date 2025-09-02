// import 'package:flutter/material.dart';
// import 'register.dart';

// void main() {
//   runApp(MyWidget());
// }

// class MyWidget extends StatelessWidget {
//   const MyWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: ScreenA(credentials: []),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class ScreenA extends StatefulWidget {
//   final List<Map<String, String>> credentials;
//   const ScreenA({super.key, required this.credentials});

//   @override
//   State<ScreenA> createState() => _ScreenAState();
// }

// class _ScreenAState extends State<ScreenA> {
//   final TextEditingController usernam = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   bool isButtonEnabled = false;

//   void _validateForm() {
//     setState(() {
//       isButtonEnabled =
//           usernam.text.trim().isNotEmpty && password.text.trim().isNotEmpty;
//     });
//   }

//   void _login() {
//     _validateForm();
//     if (isButtonEnabled) {
//       bool found = widget.credentials.any(
//         (cred) =>
//             cred['username'] == usernam.text.trim() &&
//             cred['password'] == password.text.trim(),
//       );

//       if (found) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ScreenB(
//               name: usernam.text.trim(),
//               password: password.text.trim(),
//             ),
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Invalid username or password")),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: usernam,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: "Enter Name",
//               ),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               controller: password,
//               obscureText: true,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: "Enter Password",
//               ),
//             ),
//             SizedBox(height: 40),
//             ElevatedButton(
//               onPressed: _login,
//               child: Text("Login"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) =>
//                         Register(credentials: widget.credentials),
//                   ),
//                 );
//               },
//               child: Text("Create an Account?"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class ScreenB extends StatelessWidget {
//   final String name;
//   final String password;
//   const ScreenB({super.key, required this.name, required this.password});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Home Screen")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Welcome", style: TextStyle(fontSize: 30)),
//             SizedBox(height: 20),
//             Text("Name: $name"),
//             Text("Password: $password"),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text("Log out"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
