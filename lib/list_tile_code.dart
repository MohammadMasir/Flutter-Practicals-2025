import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: LisViewBuilder()));
}

class LisViewBuilder extends StatelessWidget {
  void _showSnackBar(BuildContext context, String name, String designations) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Hello $name and u are designation is : $designations",
        ),
      ),
    );
  }

  final List<Map<String, String>> Students = [
    {"id": "1", "name": "Masir", "designations": "Java dev"},
    {"id": "2", "name": "Prashant", "designations": "Web dev"},
    {"id": "3", "name": "Shivam", "designations": "UI/UX des"},
    {"id": "4", "name": "Sankalp", "designations": "Full stack"},
    {"id": "5", "name": "Yadnyesh", "designations": "Backend dev"},
  ];

LisViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Card View")),
      body: ListView.separated(
        itemCount: Students.length,

        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(Students[index]["id"] ?? ""),
            subtitle: Text(Students[index]["name"] ?? ""),
            trailing: Text(Students[index]["designations"] ?? ""),
            onTap: () => _showSnackBar(
              context,
              Students[index]["name"] ?? "",
              Students[index]["designations"] ?? "",
            ),
          );
        },
        separatorBuilder: (context, index) => Divider(color: Colors.blue),
      ),
    );
  }
}
