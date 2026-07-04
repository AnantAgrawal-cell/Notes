import 'package:flutter/material.dart';

// contains all buttons used in home page
class HomePageComponents {
  //button with a text title
  Widget buttonWithTitle(
    String title,
    TextEditingController titleController,
    bool maxLine,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: "PlaywritelE",
            fontSize: 18,
          ),
        ),
        SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 2),
            color: Colors.yellow[200],
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8),
            child: TextField(
              controller: titleController,
              maxLines: maxLine ? 10 : 1,
            ),
          ),
        ),
      ],
    );
  }

  Widget floatButton(VoidCallback onTap) {
    return GestureDetector(
      //function for float button
      onTap: onTap,

      //body for float button
      child: Container(
        decoration: BoxDecoration(
          color: Colors.yellow[700],
          borderRadius: BorderRadius.circular(52),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Icon(Icons.add, size: 50),
        ),
      ),
    );
  }
}
