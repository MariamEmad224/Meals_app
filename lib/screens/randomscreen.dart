import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:work/screens/resultscreen.dart';
import 'package:work/shared/cubits/meal_app_cubit.dart';

class randomscreen extends StatelessWidget {
  const randomscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Image.network
            ("https://img.myloview.com/posters/empty-plate-and-cutlery-dark-wooden-background-for-recipes-vertical-700-174356330.jpg"
              "",
            fit: BoxFit.fill,
            height: double.infinity,

            ),
      
          const Align(
            alignment: Alignment.topRight,
            child: Text('  \n Do you   \n want to Try \n arandom dish ?\n',
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [Shadow(
                offset:Offset(2.0, 2.0) ,
                blurRadius: 9.0,
                color: Colors.grey,
              )]

      
            ),
              softWrap: true,


              textAlign: TextAlign.right,
            ),
          ),
          GestureDetector(
            onTap: (){
              MealAppCubit.get(context).getrandom();
              Navigator.push(context, MaterialPageRoute(builder: (_)=>resultscreen()));
      
            },
            child: Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 180),
                child: Container(
                  width: 150,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(200),
                    color:  Color(0xFF352724),
                  ),
                  child: Center(
                    child: Text(
                      'Try',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 50,
                        fontWeight: FontWeight.bold,

                      ),
                    ),
                  ),

                ),
              ),
            ),
          ),
      
      
        ],
          ),
    );
  }
}

