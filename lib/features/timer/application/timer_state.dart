part of 'timer_bloc.dart';

/// The `sealed class TimerState extends Equatable` in Dart is defining a base class `TimerState` that
/// is marked as `sealed`. In Dart, a sealed class restricts its subclasses to be defined in the same
/// file. This helps in ensuring that all possible subclasses of `TimerState` are known and handled
/// within the same file.
sealed class TimerState extends Equatable {
  const TimerState(this.duration, this.initialDuration, this.laps);
  final int duration;
  final int initialDuration;
  final List<int> laps;

  @override
  List<Object> get props => [duration, initialDuration, laps];
}

/// The `TimerInitial` class represents the initial state of a timer with a specified duration in Dart.
class TimerInitial extends TimerState {
  const TimerInitial(super.duration, super.initialDuration, super.laps);

  @override
  String toString() => 'TimerInitial { duration: $duration, initialDuration: $initialDuration }';
}

/// The `TimerTicking` class represents the state of a timer that is currently ticking with a specific
/// duration.
class TimerTicking extends TimerState {
  const TimerTicking(super.duration, super.initialDuration, super.laps);

  @override
  String toString() => 'TimerTicking { duration: $duration }_';
}

/// The `TimerFinished` class represents a state where the timer has finished.
class TimerRunComplete extends TimerState {
  const TimerRunComplete(int initialDuration, List<int> laps) : super(0, initialDuration, laps);
}