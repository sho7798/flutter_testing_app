import 'package:flutter/material.dart';
import 'counter_bloc/counter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home());
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final CounterBloc _bloc = CounterBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('counter app with bloc pattern')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          StreamBuilder<int>(
            stream: _bloc.getCounter(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Center(
                  child: Text(
                    'The counter is ${snapshot.data}',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                );
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else {
                return SizedBox.shrink();
              }
            },
          ),
          SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  _bloc.increment();
                },
                child: Text('Increment'),
              ),
              SizedBox(width: 8.0),
              ElevatedButton(
                onPressed: () {
                  _bloc.decrement();
                },
                child: Text('Decrement'),
              ),
              SizedBox(width: 8.0),
              ElevatedButton(
                onPressed: () {
                  _bloc.reset();
                },
                child: Text('Reset'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  dispose() {
    _bloc.dispose();
    super.dispose();
  }
}
