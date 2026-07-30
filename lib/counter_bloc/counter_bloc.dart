import 'dart:async';

class CounterBloc {
  final StreamController<int> _controller = StreamController<int>();
  int _counter = 0;

  void increment() {
    _counter++;
    _controller.sink.add(_counter);
  }

  void decrement() {
    if (_counter <= 0) {
      return;
    }
    _counter--;
    _controller.sink.add(_counter);
  }

  void reset() {
    _counter = 0;
    _controller.sink.add(_counter);
  }

  Stream<int> getCounter() {
    return _controller.stream;
  }

  void dispose() {
    _controller.close();
  }
}
