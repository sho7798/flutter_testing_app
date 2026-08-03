import 'package:testing_app/features/search/data/model/city_model.dart';

sealed class CitySearchState {}

class CitySearchInitial extends CitySearchState {}

class CitySearchLoading extends CitySearchState {}

class CitySearchSuccess extends CitySearchState {
  final CityModel cityModel;
  CitySearchSuccess(this.cityModel);
}

class CitySearchError extends CitySearchState {
  final String message;
  CitySearchError(this.message);
}
