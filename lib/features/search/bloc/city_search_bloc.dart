import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../../features/search/bloc/city_search_event.dart';
import '../../../../features/search/bloc/city_search_state.dart';
import '../../../../features/search/data/model/city_model.dart';
import '../../../../features/search/data/services/search_api_service.dart';
import 'package:rxdart/rxdart.dart';

class CitySearchBloc extends Bloc<CitySearchEvent, CitySearchState> {
  final SearchApiService _service = GetIt.I.get();

  CitySearchBloc() : super(CitySearchInitial()) {
    on<CitySearchRequestedEvent>(
      _searchCity,
      transformer: (events, mapper) {
        return events
            //String Transformer using RxDart
            .debounceTime(const Duration(milliseconds: 500))
            .switchMap(mapper);
      },
    );
  }

  void _searchCity(
    CitySearchRequestedEvent event,
    Emitter<CitySearchState> emitter,
  ) async {
    try {
      emitter(CitySearchLoading());
      CityModel cityModel = await _service.searchCity(
        name: event.cityName,
        count: 15,
      );
      emitter(CitySearchSuccess(cityModel));
    } catch (e) {
      emitter(CitySearchError('Failed to search for the city.'));
    }
  }
}
