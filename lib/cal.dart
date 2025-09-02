import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen());
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginForm();
}

class LoginForm extends State<LoginScreen> {
  var firstNo = TextEditingController();
  var secondNo = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculate")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: firstNo,
              decoration: InputDecoration(labelText: 'First number :'),
            ),
            SizedBox(height: 12),
            TextField(
              controller: secondNo,
              decoration: InputDecoration(labelText: 'Second number :'),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    int n1 = int.parse(firstNo.text.toString());
                    int n2 = int.parse(secondNo.text.toString());

                    int res = n1 + n2;
                    print("Result :${res.toString()}");
                  },
                  child: Text('+'),
                ),
                ElevatedButton(
                  onPressed: () {
                    int n1 = int.parse(firstNo.text.toString());
                    int n2 = int.parse(secondNo.text.toString());

                    int res = n1 - n2;
                    print("Result :${res.toString()}");
                  },
                  child: Text('-'),
                ),
                ElevatedButton(
                  onPressed: () {
                    int n1 = int.parse(firstNo.text.toString());
                    int n2 = int.parse(secondNo.text.toString());

                    int res = n1 * n2;
                    print("Result :${res.toString()}");
                  },
                  child: Text('*'),
                ),
                ElevatedButton(
                  onPressed: () {
                    int n1 = int.parse(firstNo.text.toString());
                    int n2 = int.parse(secondNo.text.toString());

                    double res = n1 / n2;
                    print("Result :${res.toString()}");
                  },
                  child: Text('/'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
