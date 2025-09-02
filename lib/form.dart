import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen1());
  }
}

class LoginScreen1 extends StatefulWidget {
  const LoginScreen1({super.key});

  @override
  State<LoginScreen1> createState() => LoginForm();
}

class LoginForm extends State<LoginScreen1> {
  var uname = TextEditingController();
  var passwd = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: uname,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            SizedBox(height: 12),
            TextField(
              controller: passwd,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
              obscuringCharacter: '#',
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String unam = uname.text.toString();
                // String passw = passwd.text.toString();
                print("Username :$unam");
                // print("Password :$passw");
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}


