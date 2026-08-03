import '../../../features/weather_detail/data/models/weather_detail_model.dart';

sealed class WeatherDetailState {}

class WeatherDetailLoading extends WeatherDetailState {}

class WeatherDetailSuccess extends WeatherDetailState {
  final WeatherDetail detail;
  WeatherDetailSuccess({required this.detail});
}

class WeatherDetailError extends WeatherDetailState {
  final String errorMessage;
  WeatherDetailError({required this.errorMessage});
}
