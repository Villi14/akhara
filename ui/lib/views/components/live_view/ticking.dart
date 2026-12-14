// Running clocks: the time format and a widget that redraws on its own timer.

import 'package:flutter/widgets.dart';

/// "1:05.3" / "0:09.8"; negative clocks show as 0.
String formatClock(int ms) {
  if (ms < 0) ms = 0;
  final minutes = ms ~/ 60000;
  // whole tenths, cut and not rounded: 59.97 s would show as 0:60.0
  final tenths = ms % 60000 ~/ 100;
  final seconds = '${tenths ~/ 10}'.padLeft(2, '0');
  return '$minutes:$seconds.${tenths % 10}';
}

/// Keeps a widget redrawing at [interval] (for running clocks).
class Ticking extends StatefulWidget {
  final Duration interval;
  final WidgetBuilder builder;
  const Ticking({
    super.key,
    this.interval = const Duration(milliseconds: 100),
    required this.builder,
  });
  @override
  State<Ticking> createState() => _TickingState();
}

class _TickingState extends State<Ticking> with SingleTickerProviderStateMixin {
  late final ticker = createTicker((_) {
    final now = DateTime.now();
    if (now.difference(last) >= widget.interval) {
      last = now;
      setState(() {});
    }
  });
  DateTime last = DateTime.now();

  @override
  void initState() {
    super.initState();
    ticker.start();
  }

  @override
  void dispose() {
    ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
