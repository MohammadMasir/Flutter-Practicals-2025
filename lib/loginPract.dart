import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HomeScreen()));
}

mixin Util {
  static List<Student> studentList = [];

  bool isInvalid(String username, String password) {
    return username.trim().isEmpty || password.trim().isEmpty;
  }

  bool passwordMatch(String password, String confirmPassword) {
    return password.trim() == confirmPassword.trim();
  }
}

class Student {
  final String username;
  final String batch;
  final String percentage;
  final String password;

  Student({
    required this.username,
    required this.batch,
    required this.percentage,
    required this.password,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello!"), backgroundColor: Colors.blue),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Login"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Register"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterForm();
}

class RegisterForm extends State<RegisterScreen> with Util {
  var usernameInput = TextEditingController();
  var batchInput = TextEditingController();
  var percentageInput = TextEditingController();
  var passwordInput = TextEditingController();
  var confirmedPasswordInput = TextEditingController();

  void clearFields() {
    usernameInput.clear();
    batchInput.clear();
    percentageInput.clear();
    passwordInput.clear();
    confirmedPasswordInput.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: usernameInput,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              SizedBox(height: 12),
              TextField(
                controller: batchInput,
                decoration: InputDecoration(labelText: 'Class'),
              ),
              SizedBox(height: 12),
              TextField(
                controller: percentageInput,
                decoration: InputDecoration(labelText: 'Percentage'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 12),
              TextField(
                controller: passwordInput,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                obscuringCharacter: '#',
              ),
              SizedBox(height: 12),
              TextField(
                controller: confirmedPasswordInput,
                decoration: InputDecoration(labelText: 'Confirm Password'),
                obscureText: true,
                obscuringCharacter: '#',
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (isInvalid(usernameInput.text, passwordInput.text)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Enter Username and Password..")),
                    );
                  } else if (!passwordMatch(
                      passwordInput.text, confirmedPasswordInput.text)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Passwords do not Match..")),
                    );
                  } else {
                    Util.studentList.add(
                      Student(
                        username: usernameInput.text,
                        batch: batchInput.text,
                        percentage: percentageInput.text,
                        password: passwordInput.text,
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Welcome ${usernameInput.text}! You're Registered Successfully!",
                        ),
                      ),
                    );
                    clearFields();
                    Navigator.pop(context);
                  }
                },
                child: Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginForm();
}

class LoginForm extends State<LoginScreen> with Util {
  var uname = TextEditingController();
  var passwd = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Form")),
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
                bool found = false;
                for (int i = 0; i < Util.studentList.length; i++) {
                  Student student = Util.studentList[i];
                  if (uname.text == student.username &&
                      passwd.text == student.password) {
                    found = true;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WelcomePage(
                          message: "Welcome ${student.username}!",
                        ),
                      ),
                    );
                    break;
                  }
                }
                if (!found) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Invalid Username or Password")),
                  );
                }
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class WelcomePage extends StatelessWidget {
  final String message;
  const WelcomePage({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Students List"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              message,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: Util.studentList.length,
              itemBuilder: (context, index) {
                Student student = Util.studentList[index];
                return ListTile(
                  leading: Icon(Icons.person),
                  title: Text(student.username),
                  subtitle:
                      Text("Class: ${student.batch} | ${student.percentage}%"),
                  trailing: Text(student.password),
                );
              },
              separatorBuilder: (context, index) => Divider(color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }
}
