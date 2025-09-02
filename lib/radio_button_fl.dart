import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: RadioButtonClass());
  }
}

class RadioButtonClass extends StatefulWidget {
  const RadioButtonClass({super.key});

  @override
  State<RadioButtonClass> createState() => _RadioButtonClassState();
}

class _RadioButtonClassState extends State<RadioButtonClass> {
  String? selectedGender;
  bool isAgreementSelected = false;
  bool isEnglish = false;
  bool isHindi = false;
  bool isMarathi = false;
  String? selectedClass;

  List<String> selectClass = ["FYCS", "SYCS", "TYCS"];

  void _showSnankBar(String selectedGender, bool isAgreementSelected) {
    if (isAgreementSelected) {
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Selected Data:\nGender: $selectedGender\nLanguages: ${getLanguageSelected()}\nAgreement: ${isAgreementSelected ? "Accepted" : "Not Accepted"} \n Selected Class : $selectedClass",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Plz select the aggrement",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
    }

    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Gender",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: Text("Male"),
              leading: Radio<String>(
                value: "Male",
                groupValue: selectedGender,
                onChanged: (String? value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),
            ),
            ListTile(
              title: Text("Female"),
              leading: Radio<String>(
                value: "Female",
                groupValue: selectedGender,
                onChanged: (String? value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Select Languages",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Text("English"),
              value: isEnglish,
              onChanged: (bool? value) {
                setState(() {
                  isEnglish = value ?? false;
                });
              },
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Text("Marathi"),
              value: isMarathi,
              onChanged: (bool? value) {
                setState(() {
                  isMarathi = value ?? false;
                });
              },
            ),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Text("Hindi"),
              value: isHindi,
              onChanged: (bool? value) {
                setState(() {
                  isHindi = value ?? false;
                });
              },
            ),
            Divider(),
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Text("Accept Terms and Conditions"),
              value: isAgreementSelected,
              onChanged: (bool? value) {
                setState(() {
                  isAgreementSelected = value ?? false;
                });
              },
            ),
            SizedBox(height: 20),
            Text(
              "Class : ",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(20, 10, 0, 0),
              child: DropdownButton<String>(
                hint: Text("Select Class"),
                value: selectedClass,
                items: selectClass.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? value) {
                  selectedClass = value;
                },
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(100),
              child: ElevatedButton(
                onPressed: () {
                  _showSnankBar(
                    selectedGender ?? "None",
                    (isAgreementSelected ? true : false),
                  );
                },
                child: Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getLanguageSelected() {
    List<String> selectedLang = [];
    if (isEnglish) selectedLang.add("English");
    if (isHindi) selectedLang.add("Hindi");
    if (isMarathi) selectedLang.add("Marathi");
    return selectedLang.isNotEmpty ? selectedLang.join(", ") : "None";
  }
}
