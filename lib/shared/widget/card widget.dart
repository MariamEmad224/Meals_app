import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/M_Model.dart';

class cardcontant extends StatelessWidget {
  final Meals meal;
  const cardcontant({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.brown.shade200,

      shadowColor: Colors.grey,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(meal.strMealThumb!,
                fit:BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 5,
            ),

            Text(meal.strMeal!,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),),


          ],
        ),
      ),

    );
  }
}
