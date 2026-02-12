
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work/shared/network/remote/dio_helper/dio_helper.dart';


import '../../model/D_Model.dart';
import '../../model/M_Model.dart';
import '../../model/c_Model.dart';
import '../constent/const.dart';
import '../network/remote/endpoints/endpoint.dart';

part 'meal_app_state.dart';

class MealAppCubit extends Cubit<MealAppState> {

  MealAppCubit() : super(MealAppInitial());
  static MealAppCubit get(context) => BlocProvider.of(context);

  MealModel ? homedata  ;
  deatils ?  deatilsdata ;
  category? categorydata ;

  // get meals form egypt
void gethomedata()async{
  emit(GetHomeDataLoading());
  try{
    Response response= await DioHelper.getRequest(endpoint: Ary
        ,queryParameters: {
    'a': A,
    });

    if(response.statusCode! == 200){

      homedata = MealModel.fromJson(response.data);


      emit(GetHomeDataSuccessful());
      
    }
    else{
      emit(GetHomeDataError());
    }
    
  }
  catch(error){
    print(error.toString());
    emit(GetHomeDataError());
  }
}
// get details
void getdetils(String idMeal)async{
  emit(GetDetailsLoading());
  try{
    Response response =await DioHelper.getRequest(endpoint: details,queryParameters: {
     'i': idMeal,
    });
    if(response.statusCode! == 200){
      deatilsdata = deatils.fromJson(response.data);
      emit(GetDetailsSuccessful());

    }
    else{
      emit(GetDetailsError());
    }
  }
  catch(error){
    emit(GetDetailsError());
  }
}
// get category

  void getcategorydata()async{
    emit(GetCategoryLoading());
    try{
      Response response= await DioHelper.getRequest(endpoint: CATEGORY);
      if(response.statusCode! == 200){
        categorydata = category.fromJson(response.data);
        emit(GetCategorySuccessful());

      }
      else{
        emit(GetCategoryError());
      }

    }
    catch(error){
      print(error.toString());
      emit(GetCategoryError());
    }
  }
  // get on meal from category
void getmeal(String name)async{
  emit(GetHomeDataLoading());
  try{
    Response response= await DioHelper.getRequest(endpoint: Ary
        ,queryParameters: {
          'c': name,
        });

    if(response.statusCode! == 200){

      homedata = MealModel.fromJson(response.data);


      emit(GetHomeDataSuccessful());

    }
    else{
      emit(GetHomeDataError());
    }

  }
  catch(error){
    print(error.toString());
    emit(GetHomeDataError());
  }


}
// get random dish
void getrandom()async{
  emit(GetDetailsLoading());
  try{
    Response response =await DioHelper.getRequest(endpoint: RANDOM );
    if(response.statusCode! == 200){
      deatilsdata = deatils.fromJson(response.data);
      emit(GetDetailsSuccessful());

    }
    else{
      emit(GetDetailsError());
    }
  }
  catch(error){
    emit(GetDetailsError());
  }
}


}
  
  
  
