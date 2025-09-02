// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: RegistrationSnack(),
//     );
//   }
// }

// class RegistrationSnack extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() => RegistrationSnackState();
// }

// class RegistrationSnackState extends State<RegistrationSnack> {
//   final name = TextEditingController();
//   final pass = TextEditingController();

//   String? selectedGender;
//   bool selectedEnglish = false;
//   bool selectedSpanish = false;
//   bool selectedFrench = false;
//   bool selectedGerman = false;

//   List<String> courses = ["BCA", "BBA", "MBA", "MCA", "BSc IT"];
//   String? selectedCourse;

//   void _showData() {
//     String data =
//         "Name: ${name.text}\n"
//         "Password: ${pass.text}\n"
//         "Course: $selectedCourse\n"
//         "Gender: $selectedGender\n"
//         "Languages: "
//         "${selectedEnglish ? "English " : ""}"
//         "${selectedSpanish ? "Spanish " : ""}"
//         "${selectedFrench ? "French " : ""}"
//         "${selectedGerman ? "German" : ""}";

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(data), duration: Duration(seconds: 3)),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Student Registration"),
//         backgroundColor: Colors.deepPurple,
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TextField(
//               controller: name,
//               decoration: InputDecoration(labelText: "Full Name"),
//             ),
//             TextField(
//               controller: pass,
//               decoration: InputDecoration(labelText: "Password"),
//               obscureText: true,
//               obscuringCharacter: "*",
//             ),
//             const SizedBox(height: 20),

//             Text("Select Gender:"),
//             Wrap(
//               spacing: 10,
//               children: [
//                 SizedBox(
//                   width: 150,
//                   child: RadioListTile(
//                     title: Text("Male"),
//                     value: "Male",
//                     groupValue: selectedGender,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedGender = value as String?;
//                       });
//                     },
//                   ),
//                 ),
//                 SizedBox(
//                   width: 150,
//                   child: RadioListTile(
//                     title: Text("Female"),
//                     value: "Female",
//                     groupValue: selectedGender,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedGender = value as String?;
//                       });
//                     },
//                   ),
//                 ),
//                 SizedBox(
//                   width: 150,
//                   child: RadioListTile(
//                     title: Text("Other"),
//                     value: "Other",
//                     groupValue: selectedGender,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedGender = value as String?;
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),
//             Text("Select Languages:"),
//             CheckboxListTile(
//               title: Text("English"),
//               value: selectedEnglish,
//               onChanged: (value) {
//                 setState(() {
//                   selectedEnglish = value ?? false;
//                 });
//               },
//             ),
//             CheckboxListTile(
//               title: Text("Spanish"),
//               value: selectedSpanish,
//               onChanged: (value) {
//                 setState(() {
//                   selectedSpanish = value ?? false;
//                 });
//               },
//             ),
//             CheckboxListTile(
//               title: Text("French"),
//               value: selectedFrench,
//               onChanged: (value) {
//                 setState(() {
//                   selectedFrench = value ?? false;
//                 });
//               },
//             ),
//             CheckboxListTile(
//               title: Text("German"),
//               value: selectedGerman,
//               onChanged: (value) {
//                 setState(() {
//                   selectedGerman = value ?? false;
//                 });
//               },
//             ),

//             const SizedBox(height: 20),
//             Text("Select Course"),
//             const SizedBox(height: 10),
//             DropdownButton<String>(
//               isExpanded: true,
//               hint: Text("Choose a course"),
//               value: selectedCourse,
//               items: courses.map((String course) {
//                 return DropdownMenuItem(
//                   value: course,
//                   child: Text(course),
//                 );
//               }).toList(),
//               onChanged: (value) {
//                 setState(() {
//                   selectedCourse = value;
//                 });
//               },
//             ),

//             SizedBox(height: 30),
//             Center(
//               child: ElevatedButton(
//                 onPressed: _showData,
//                 child: Text("Submit"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
