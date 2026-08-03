import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../common/url_const.dart';
import '../../../../features/search/data/model/city_model.dart';

part 'search_api_service.g.dart';

@RestApi(baseUrl: UrlConst.searchBaseUrl)
abstract class SearchApiService {
  factory SearchApiService(Dio dio) => _SearchApiService(dio);
  @GET(UrlConst.citySearch)
  Future<CityModel> searchCity({
    @Query('name') required String name,
    @Query('count') required int count,
  });
}
