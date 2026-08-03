import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/search/bloc/city_search_bloc.dart';
import '../features/search/ui/city_search_page.dart';
import '../features/weather_detail/bloc/weather_detail_cubit.dart';
import 'features/locator/locator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpLocator();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CitySearchBloc>(create: (context) => CitySearchBloc()),
        BlocProvider<WeatherDetailCubit>(
          create: (context) => WeatherDetailCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const CitySearchPage(),
      ),
    );
  }
}
