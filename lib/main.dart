import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work/layout/Layout.dart';
import 'package:work/shared/cubits/meal_app_cubit.dart';
import 'package:work/shared/network/remote/dio_helper/dio_helper.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized(); // initialize some code natively
  await DioHelper.initializeDio();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MealAppCubit()..gethomedata(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SafeArea(
            child: mainlayout()),

      ),
    );
  }
}


