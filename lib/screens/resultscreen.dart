import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work/shared/cubits/meal_app_cubit.dart';

class resultscreen extends StatelessWidget {
  const resultscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.brown.shade300,
        appBar: AppBar(
          backgroundColor: Color(0xFF2D2013),
        ),
        body: BlocConsumer<MealAppCubit, MealAppState>(
            listener: (context, state) {},
            builder: (context, state) {
              var cubit = MealAppCubit.get(context);
              if (state is GetDetailsLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is GetDetailsError) {
                return const Center(
                  child: Text("Error while getting home data"),
                );
              } else {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          child: Image.network(
                              cubit.deatilsdata!.meals![0].strMealThumb!)),
                      const SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          cubit.deatilsdata!.meals![0].strMeal!,
                          style: TextStyle(

                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color:Color(0xFF2D2013),
                          ),
                          textAlign: TextAlign.center,

                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          height: 50,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Color(0xFF2D2013),
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              cubit.deatilsdata!.meals![0].strArea! + ' dish ',
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                     const Text(' main ingredients :',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 200,
                          width:300,
                          child: Text.rich(TextSpan(
                            children: [
                              TextSpan(text:'1- '+cubit.deatilsdata!.meals![0].strIngredient1!+'\n' ,style: TextStyle(fontSize: 25),),
                              TextSpan(text: '2- '+cubit.deatilsdata!.meals![0].strIngredient2!+'\n',style:  TextStyle(fontSize: 25),),
                              TextSpan(text: '3- '+cubit.deatilsdata!.meals![0].strIngredient3! +'\n',style: TextStyle(fontSize: 25),),
                              TextSpan(text: '4- '+cubit.deatilsdata!.meals![0].strIngredient4! +'\n',style: TextStyle(fontSize: 25),),
                              // TextSpan(text: '5- '+cubit.deatilsdata!.meals![0].strIngredient5! +'\n',style: TextStyle(fontSize: 25),),
                              // TextSpan(text: '6- '+cubit.deatilsdata!.meals![0].strIngredient6! +'\n',style: TextStyle(fontSize: 25),),
                              // TextSpan(text: '7- '+cubit.deatilsdata!.meals![0].strIngredient7! +'\n',style: TextStyle(fontSize: 25),),
                              // TextSpan(text: '8- '+cubit.deatilsdata!.meals![0].strIngredient8! +'\n',style: TextStyle(fontSize: 25),),
                            ]
                          )),
                        ),
                      ),
                      const Text(' The recipe',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          cubit.deatilsdata!.meals![0].strInstructions!,
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'for more visit :' +
                              '                                        ' +
                              cubit.deatilsdata!.meals![0].strYoutube!,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
            }));
  }
}
