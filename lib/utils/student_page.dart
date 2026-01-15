import 'package:flutter/material.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {

  TextEditingController searchController = TextEditingController();

  // Temporary dummy student list
  // Firebase connect karne ke baad yaha real data aayega
  List students = [
    {
      "name": "Aarav Sharma",
      "class": "6 - A",
      "rfid": "RFID1234",
    },
    {
      "name": "Saanvi Patel",
      "class": "7 - C",
      "rfid": "RFID4321",
    },
    {
      "name": "Rohan Mehta",
      "class": "5 - B",
      "rfid": "RFID8765",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Student Records"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          // TODO: Add Student Page
        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            // SEARCH BAR
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search student...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
              onChanged: (value){
                setState(() {});
              },
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView(
                children: students
                    .where((student) =>
                        student["name"]
                            .toString()
                            .toLowerCase()
                            .contains(searchController.text.toLowerCase())
                    )
                    .map((student) {
                  return studentCard(student);
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ---------------------------
// STUDENT CARD WIDGET
// ---------------------------
Widget studentCard(student){
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.blue.shade50,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.blue, width: 1)
    ),

    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(student["name"],
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                )
            ),

            Text("Class: ${student["class"]}"),
            Text("RFID: ${student["rfid"]}"),
          ],
        ),

        IconButton(
          onPressed: (){
            // TODO: Edit Page Coming Soon
          },
          icon: const Icon(Icons.edit, color: Colors.blue),
        )
      ],
    ),
  );
}