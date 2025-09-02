import 'package:flutter/material.dart';

class MyCheckboxListTileExample extends StatefulWidget {
  const MyCheckboxListTileExample({super.key});

  @override
  _MyCheckboxListTileExampleState createState() => _MyCheckboxListTileExampleState();
}

class _MyCheckboxListTileExampleState extends State<MyCheckboxListTileExample> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('CheckboxListTile Example')),
      body: Center(
        child: CheckboxListTile(
          title: Text('Enable Feature X'),
          value: _isChecked,
          onChanged: (bool? newValue) {
            setState(() {
              _isChecked = newValue ?? false; // Handle null for tristate
            });
          },
          activeColor: Colors.blue,
          checkColor: Colors.white,
          subtitle: Text('This enables a new feature.'),
        ),
      ),
    );
  }
}