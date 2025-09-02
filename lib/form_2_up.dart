import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var name = TextEditingController();
  var pass = TextEditingController();

  void _showSnackBar(String name, String pass) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Username: $name, Password: $pass")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Basic Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: pass,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
              obscuringCharacter: "*",
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showSnackBar(name.text, pass.text),
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
