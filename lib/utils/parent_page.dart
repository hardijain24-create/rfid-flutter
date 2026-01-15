import 'package:flutter/material.dart';

class ParentPage extends StatefulWidget {
  const ParentPage({super.key});

  @override
  State<ParentPage> createState() => _ParentPageState();
}

class _ParentPageState extends State<ParentPage> {

  TextEditingController searchController = TextEditingController();

  // Temporary dummy parent list (Firebase ke baad real data)
  List parents = [
    {
      "parent": "Rahul Sharma",
      "student": "Aarav Sharma",
      "phone": "+91 9876543210",
      "email": "rahul.sharma@email.com"
    },
    {
      "parent": "Neha Patel",
      "student": "Saanvi Patel",
      "phone": "+91 9988776655",
      "email": "neha.patel@email.com"
    },
    {
      "parent": "Raj Mehta",
      "student": "Rohan Mehta",
      "phone": "+91 8877665544",
      "email": "raj.mehta@email.com"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Parent Details"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: (){
          // TODO: Add Parent Page
        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            // SEARCH
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search parent or student...",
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
                children: parents
                    .where((parent) =>
                        parent["parent"].toString().toLowerCase().contains(searchController.text.toLowerCase()) ||
                        parent["student"].toString().toLowerCase().contains(searchController.text.toLowerCase())
                )
                    .map((parent) => parentCard(parent))
                    .toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ---------------- Parent Card UI ----------------
Widget parentCard(parent){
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
            Text(parent["parent"],
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                )
            ),

            Text("Student: ${parent["student"]}"),
            Text("Phone: ${parent["phone"]}"),
            Text("Email: ${parent["email"]}"),
          ],
        ),

        IconButton(
          onPressed: (){
            // TODO: Edit Parent Page
          },
          icon: const Icon(Icons.edit, color: Colors.blue),
        )
      ],
    ),
  );
}