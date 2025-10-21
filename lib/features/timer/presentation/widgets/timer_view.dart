import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:time_app/features/timer/application/timer_bloc.dart';
import 'package:time_app/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:time_app/features/timer/presentation/widgets/background.dart';
import 'package:time_app/features/timer/presentation/widgets/timer_text.dart';

import 'package:time_app/features/timer/presentation/widgets/laps_view.dart';

/// The TimerView class in Dart defines a widget for displaying a timer with associated actions in a
/// responsive layout.
class TimerView extends StatefulWidget {
  const TimerView({super.key});

  @override
  State<TimerView> createState() => _TimerViewState();
}

class _TimerViewState extends State<TimerView> {
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TimerBloc, TimerState>(
      listener: (context, state) {
        if (state is TimerRunComplete) {
          _audioPlayer.play(AssetSource('timer_sound.mp3'));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Timer')),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isPortrait = constraints.maxHeight > constraints.maxWidth;
            final verticalPadding = isPortrait
                ? constraints.maxHeight * 0.1
                : constraints.maxHeight * 0.05;
            return Stack(
              children: [
                const Background(),
                _TimerViewBody(verticalPadding: verticalPadding),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The _TimerViewBody class is a StatelessWidget in Dart that displays a TimerText widget with specified
/// vertical padding and ActionButtons below it.
class _TimerViewBody extends StatelessWidget {
  const _TimerViewBody({required this.verticalPadding});

  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final laps = context.select((TimerBloc bloc) => bloc.state.laps);
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(vertical: verticalPadding),
            child: const Center(child: TimerText()),
          ),
          const ActionsButtons(),
          LapsView(laps: laps),
        ],
      ),
    );
  }
}