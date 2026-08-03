import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/search/bloc/city_search_bloc.dart';
import '../../../features/search/bloc/city_search_state.dart';
import '../../../features/search/data/model/city_model.dart';
import '../../../features/weather_detail/ui/weather_detail_page.dart';
import '../bloc/city_search_event.dart';

class CitySearchPage extends StatefulWidget {
  const CitySearchPage({super.key});

  @override
  State<CitySearchPage> createState() => _CitySearchPageState();
}

class _CitySearchPageState extends State<CitySearchPage> {
  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider<CitySearchBloc>(
      create: (context) => CitySearchBloc(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text('Weather with BLoC')),
            body: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      _searchCity(context);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search City',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                      ),
                      suffixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                  Expanded(
                    child: BlocBuilder<CitySearchBloc, CitySearchState>(
                      builder: (context, state) {
                        return switch (state) {
                          CitySearchInitial() => const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search_rounded, size: 60.0),
                                Text('Search for a city'),
                              ],
                            ),
                          ),
                          CitySearchLoading() => const Center(
                            child: CircularProgressIndicator(),
                          ),
                          CitySearchSuccess(cityModel: CityModel cityModel) =>
                            _cityList(cityModel),
                          CitySearchError() => Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Failed to search'),
                              SizedBox(height: 8.0),
                              TextButton(
                                onPressed: () {
                                  _searchCity(context);
                                },
                                child: Text('Try Again'),
                              ),
                            ],
                          ),
                        };
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _searchCity(BuildContext context) {
    String city = _searchController.text.trim();
    if (city.isNotEmpty) {
      BlocProvider.of<CitySearchBloc>(
        context,
      ).add(CitySearchRequestedEvent(city));
    }
  }

  Widget _cityList(CityModel cityModel) {
    List<CitySearchModel> cities = cityModel.results ?? [];
    return ListView.builder(
      itemCount: cities.length,
      itemBuilder: (context, index) {
        final city = cities[index];
        return Card(
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WeatherDetailPage(
                    name: city.name,
                    latitude: city.latitude,
                    longitude: city.longitude,
                  ),
                ),
              );
            },
            title: Text(city.name),
            subtitle: Text(city.country ?? ""),
          ),
        );
      },
    );
  }
}
