import 'package:flutter/material.dart';

class LapsView extends StatelessWidget {
  const LapsView({super.key, required this.laps});

  final List<int> laps;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: laps.length,
      itemBuilder: (context, index) {
        final lap = laps[index];
        final minutesStr = ((lap / 60) % 60).floor().toString().padLeft(2, '0');
        final secondsStr = (lap % 60).floor().toString().padLeft(2, '0');
        return ListTile(
          title: Text('Lap ${index + 1}'),
          trailing: Text('$minutesStr:$secondsStr'),
        );
      },
    );
  }
}
