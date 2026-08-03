import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/weather_detail/data/services/weather_detail_service.dart';
import '../../features/search/data/services/search_api_service.dart';

Future<void> setUpLocator() async {
  GetIt getIt = GetIt.I;
  Dio dio = Dio();
  getIt.registerSingleton(SearchApiService(dio));
  getIt.registerSingleton(WeatherDetailService(dio));
}
