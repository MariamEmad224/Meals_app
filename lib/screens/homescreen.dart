import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work/screens/resultscreen.dart';

import 'package:work/shared/widget/card%20widget.dart';

import '../shared/cubits/meal_app_cubit.dart';



class homescreen extends StatelessWidget {
  const homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = MealAppCubit.get(context);
    cubit.gethomedata();
    return BlocConsumer<MealAppCubit,MealAppState>(


        listener: ( context, state) {  },

      builder: (context, state) {


        if (state is GetHomeDataLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        else if (state is GetHomeDataError) {
          return const Center(
            child: Text(
                "Error while getting home data"
            ),
          );
        }
        else {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
                gridDelegate:const  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap:(){
                      cubit.getdetils(cubit.homedata!.meals![index].idMeal!);
                      Navigator.push(context, MaterialPageRoute(builder:(_)=>resultscreen()));
                    },
                      child:cardcontant ( meal:cubit.homedata!.meals![index] ),
                  );
                },
                itemCount:cubit.homedata!.meals!.length),
          );
        }
      });


  }
}
