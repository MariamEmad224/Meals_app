import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work/screens/resultcatscreen.dart';

import 'package:work/shared/cubits/meal_app_cubit.dart';

import '../model/c_Model.dart';
import '../shared/widget/cardcategory.dart';


class categoryscreen extends StatelessWidget {
  const categoryscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = MealAppCubit.get(context);
    cubit.getcategorydata();
    return  BlocConsumer<MealAppCubit,MealAppState>
      (listener:(context,state){
        if(state is GetCategorySuccessful){
          print( 'Ok');
        }
       // print(state);
    },
      builder: (context,state){

        if(state is GetCategoryLoading){
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        else if(state is GetCategoryError){
          return const Center(
            child: Text(
                "Error while getting home data"
            ),
          );

        }
        else{
          return ListView.separated(
              itemBuilder: (context,index){
             return GestureDetector(
               onTap: (){
                 cubit.getmeal(cubit.categorydata!.categories![index].strCategory!);
                 Navigator.push(context, MaterialPageRoute(builder: (_)=>resuitcat()));

               },
                 child: cardcat( category:cubit.categorydata!.categories![index])) ;
          },

                separatorBuilder: (context,index){
           return const SizedBox(
              height: 4,
            );
              },
              itemCount:cubit.categorydata!.categories!.length);

        }



    },
         );

  }

}
