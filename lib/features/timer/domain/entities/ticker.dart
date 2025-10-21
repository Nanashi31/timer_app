/// The `Ticker` class in Dart provides a stream of integers that emit a value every second.
class Ticker {
  const Ticker();

  Stream<int> tick({int ticks = 0}) {
    return Stream.periodic(const Duration(seconds: 1), (x) => ticks - x - 1)
        .take(ticks);
  }
}