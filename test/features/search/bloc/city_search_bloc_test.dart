import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:get_it/get_it.dart';
import 'package:testing_app/features/search/data/services/search_api_service.dart';
import 'package:testing_app/features/search/data/model/city_model.dart';
import 'package:testing_app/features/search/bloc/city_search_bloc.dart';
import 'package:testing_app/features/search/bloc/city_search_event.dart';
import 'package:testing_app/features/search/bloc/city_search_state.dart';

class MockCitySearchService extends Mock implements SearchApiService {}

void main() {
  late MockCitySearchService mockService;
  late CityModel mockModel;

  setUp(() {
    mockService = MockCitySearchService();
    mockModel = CityModel(
      results: [],
    ); // Adjust if CityModel has required fields
    GetIt.I.registerSingleton<SearchApiService>(mockService);
  });

  tearDown(() {
    GetIt.I.reset();
  });

  group('CitySearchBloc', () {
    blocTest<CitySearchBloc, CitySearchState>(
      'emits [CitySearchLoading, CitySearchSuccess] when search is successful',
      build: () {
        when(
          () => mockService.searchCity(
            name: any(named: 'name'),
            count: any(named: 'count'),
          ),
        ).thenAnswer((_) async => mockModel);
        return CitySearchBloc();
      },
      act: (bloc) => bloc.add(CitySearchRequestedEvent('Singapore')),
      wait: const Duration(milliseconds: 600), // due to debounce
      expect: () => [
        isA<CitySearchLoading>(),
        isA<CitySearchSuccess>().having(
          (s) => s.cityModel,
          'cityModel',
          mockModel,
        ),
      ],
      verify: (_) {
        verify(
          () => mockService.searchCity(name: 'Singapore', count: 15),
        ).called(1);
      },
    );

    blocTest<CitySearchBloc, CitySearchState>(
      'emits [CitySearchLoading, CitySearchFailed] when service throws error',
      build: () {
        when(
          () => mockService.searchCity(
            name: any(named: 'name'),
            count: any(named: 'count'),
          ),
        ).thenThrow(Exception('error'));
        return CitySearchBloc();
      },
      act: (bloc) => bloc.add(CitySearchRequestedEvent('Unknown')),
      wait: const Duration(milliseconds: 600),
      expect: () => [
        isA<CitySearchLoading>(),
        isA<CitySearchError>().having(
          (f) => f.message,
          'errorMessage',
          'Failed to search for the city.',
        ),
      ],
    );
  });
}
