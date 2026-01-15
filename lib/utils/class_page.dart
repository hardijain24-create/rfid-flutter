import 'package:flutter/material.dart';

class ClassPage extends StatefulWidget {
  const ClassPage({super.key});

  @override
  State<ClassPage> createState() => _ClassPageState();
}

class _ClassPageState extends State<ClassPage> {

  TextEditingController searchController = TextEditingController();

  // Temporary Dummy Data - Firebase ke baad real data
  List classes = [
    {
      "class": "5th Standard",
      "division": "A",
      "strength": "32 Students"
    },
    {
      "class": "6th Standard",
      "division": "B",
      "strength": "28 Students"
    },
    {
      "class": "7th Standard",
      "division": "C",
      "strength": "30 Students"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Class & Division"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: (){
          // TODO: Add Class Page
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
                hintText: "Search class...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                ),
              ),
              onChanged: (value){
                setState(() {});
              },
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView(
                children: classes
                    .where((cls) =>
                    cls["class"]
                        .toString()
                        .toLowerCase()
                        .contains(searchController.text.toLowerCase())
                )
                    .map((cls) => classCard(cls))
                    .toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}


// ---------------- CLASS TILE UI ----------------
Widget classCard(classData){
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
            Text(
              classData["class"],
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold
              ),
            ),

            Text("Division: ${classData["division"]}"),
            Text("Strength: ${classData["strength"]}"),
          ],
        ),

        IconButton(
          onPressed: (){
            // TODO: Edit Class Page
          },
          icon: const Icon(Icons.edit, color: Colors.blue),
        )
      ],
    ),
  );
}