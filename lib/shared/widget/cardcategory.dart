import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:work/model/c_Model.dart';

class cardcat extends StatelessWidget {
  final Categories category;
  const cardcat({super.key, required this.category,});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Color(0xFFFF9A29),
            radius: 200,
            child: Image.network(
              fit: BoxFit.cover,
                category.strCategoryThumb!,
            ),
          ),
        ),

        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Text(// wrap with clip bath widget
              category.strCategory!,
            style:  const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 50,
              color: Colors.white,
            ),
             // textAlign: TextAlign.right,
            ),
          ),
        ),

      ],

    );
  }
}
