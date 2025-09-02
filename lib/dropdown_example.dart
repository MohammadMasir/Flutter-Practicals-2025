import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DropdownExample());
  }
}

class DropdownExample extends StatefulWidget {
  const DropdownExample({super.key});

  @override
  State<DropdownExample> createState() => _DropdownExampleState();
}

class _DropdownExampleState extends State<DropdownExample> {
  List<String> items = ['Apple', "Mango", "Cherry", "Lemon"];
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" DropDown Example")),
      body: Center(
        child: DropdownButton<String>(
          hint: Text("Select Fruit"),
          value: selectedItem,
          items: items.map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
          onChanged: (String? fruit) {
            setState(() {
              selectedItem = fruit!;
            });
          },
        ),
      ),
      
    );
  }
}
