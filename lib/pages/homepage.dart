import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes/components/buttons.dart';
import 'package:notes/components/notetile.dart';
import 'package:notes/pages/detail.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  //addign task function on floating action button
  TextEditingController titleController =
      TextEditingController(); // for task Title

  TextEditingController descriptionController = TextEditingController();
  var id;
  addTask() {
    titleController.clear();
    descriptionController.clear();

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
            side: BorderSide(color: Colors.black, width: 2),
          ),
          backgroundColor: Colors.yellow,
          content: Container(
            height: 500,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  // for taking title
                  HomePageComponents().buttonWithTitle(
                    "Enter Note Name",
                    titleController,
                    false,
                  ),
                  // for taking description
                  SizedBox(height: 20),

                  HomePageComponents().buttonWithTitle(
                    "Enter Note Description",
                    descriptionController,
                    true,
                  ),

                  SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      //button to add task
                      GestureDetector(
                        onTap: () {
                          FirebaseFirestore.instance.collection("Notes").add({
                            "NoteTitle": titleController.text,
                            "NoteDescription": descriptionController.text,
                            "Date": DateFormat(
                              "dd:MM:yyyy",
                            ).format(DateTime.now()),
                            "Time": TimeOfDay.now().format(context),
                          });
                          Navigator.pop(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 2),
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.yellow[700],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 8.0,
                              bottom: 8,
                              left: 10,
                              right: 10,
                            ),
                            child: Text(
                              "Add Note",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                fontFamily: "Merienda",
                              ),
                            ),
                          ),
                        ),
                      ),

                      //button to cancel
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 2),
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.yellow[700],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 8.0,
                              bottom: 8,
                              left: 10,
                              right: 10,
                            ),
                            child: Text(
                              "Cancel ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                fontFamily: "Merienda",
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //background color
      backgroundColor: Colors.yellow[100],
      // App Bar for the home page
      appBar: AppBar(
        title: Text(
          "My Notes",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 44,
            fontFamily: "Hurricane",
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.yellow[700],
      ),

      // floating Action button
      floatingActionButton: HomePageComponents().floatButton(addTask),

      // Main body for the app
      body: SafeArea(
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Notes").snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(
                child: Text(
                  "No Notes Present",
                  style: TextStyle(fontSize: 30, fontFamily: "Merienda"),
                ),
              );
            }
            final noteDocs = snapshot.data!.docs;

            return ListView.builder(
              itemCount: noteDocs.length,
              itemBuilder: (BuildContext context, int index) {
                Map<String, dynamic> noteList = noteDocs[index].data();
                id = noteDocs[index].id;
                return GestureDetector(
                  onDoubleTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(
                          title: noteList["NoteTitle"],
                          description: noteList["NoteDescription"],
                          id: noteDocs[index].id,
                        ),
                      ),
                    );
                  },
                  child: homePageTile().noteTile(
                    noteList["NoteTitle"],
                    noteList["Date"],
                    noteList["Time"],
                    id,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
