part of 'meal_app_cubit.dart';

@immutable
sealed class MealAppState {}

final class MealAppInitial extends MealAppState {}

class GetHomeDataLoading  extends MealAppState {}
class GetHomeDataSuccessful  extends MealAppState {}
class GetHomeDataError  extends MealAppState {}

class GetDetailsLoading  extends MealAppState {}
class GetDetailsSuccessful extends MealAppState {}
class GetDetailsError  extends MealAppState {}

class GetCategoryLoading  extends MealAppState {}
class GetCategorySuccessful  extends MealAppState {}
class GetCategoryError  extends MealAppState {}


