import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final dynamic id;
  final String title;
  final String description;
  const DetailPage({
    super.key,
    required this.title,
    required this.description,
    required this.id,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late TextEditingController formatController;
  @override
  Widget build(BuildContext context) {
    formatController = TextEditingController(text: widget.description);

    updateDescription() {
      FirebaseFirestore.instance.collection("Notes").doc(widget.id).update({
        "NoteDescription": formatController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          dismissDirection: DismissDirection.down,
          duration: Duration(seconds: 2),
          content: Text(
            "Task Updated",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: Text(
          widget.title,
          style: TextStyle(
            fontFamily: "PlaywritelE",
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
      ),

      backgroundColor: Colors.yellow[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  // Text(
                  //   "Title -> ",
                  //   style: TextStyle(fontFamily: "PlaywritelE", fontSize: 34),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0, left: 18),
                    child: Text(
                      widget.title,
                      style: TextStyle(fontFamily: "Hurricane", fontSize: 62),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Divider(thickness: 4, color: Colors.yellow[800]),
              ),

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(width: 4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 20.0,
                      right: 20,
                      top: 10,
                      bottom: 10,
                    ),
                    child: TextField(
                      style: TextStyle(fontSize: 20),
                      controller: formatController,
                      maxLines: 10,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Divider(thickness: 4, color: Colors.yellow[800]),
              ),
              SizedBox(height: 30),
              GestureDetector(
                onTap: updateDescription,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 3),
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.amber,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      "Update Data",
                      style: TextStyle(fontFamily: "PlaywritelE", fontSize: 24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
