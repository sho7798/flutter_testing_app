import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:testing_app/features/weather_detail/data/services/weather_detail_service.dart';
import '../data/models/weather_detail_model.dart';
import 'weather_detail_state.dart';

class WeatherDetailCubit extends Cubit<WeatherDetailState> {
  WeatherDetailCubit() : super(WeatherDetailLoading());
  final WeatherDetailService _detailService = GetIt.I.get();
  void getWeatherDetail({
    required double latitude,
    required double longitude,
  }) async {
    try {
      emit(WeatherDetailLoading());
      WeatherDetail weatherDetail = await _detailService.getWeatherDetail(
        latitude: latitude,
        longitude: longitude,
        currentWeather: true,
      );
      emit(WeatherDetailSuccess(detail: weatherDetail));
    } catch (e) {
      emit(WeatherDetailError(errorMessage: 'Failed to load'));
    }
  }
}
