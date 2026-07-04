import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class homePageTile {
  Widget noteTile(String title, String date, String time, var key) {
    return Slidable(
      key: ValueKey(key),
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              FirebaseFirestore.instance.collection("Notes").doc(key).delete();
            },
            icon: Icons.delete,
            backgroundColor: Colors.red,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          decoration: BoxDecoration(color: Colors.yellow),
          height: 160,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: Colors.white),
              ),
              child: Column(
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 48, fontFamily: "Hurricane"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(width: 2),
                        color: Colors.yellow[800],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              date,
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "PlaywritelE",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            VerticalDivider(thickness: 1, color: Colors.black),
                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "PlaywritelE",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
