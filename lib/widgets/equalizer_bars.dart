import 'package:flutter/material.dart';

class EqualizerBars extends StatefulWidget {
  final bool isPlaying;
  final Color color;
  final double height;

  const EqualizerBars({
    super.key,
    required this.isPlaying,
    this.color = Colors.white,
    this.height = 16,
  });

  @override
  State<EqualizerBars> createState() => _EqualizerBarsState();
}

class _EqualizerBarsState extends State<EqualizerBars>
    with TickerProviderStateMixin {
  static const List<int> _durations = [320, 480, 380];
  late final List<AnimationController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = _durations
        .map(
          (ms) => AnimationController(
            vsync: this,
            duration: Duration(milliseconds: ms),
            lowerBound: 0.2,
            upperBound: 1.0,
          )..value = 0.4,
        )
        .toList();

    if (widget.isPlaying) _start();
  }

  @override
  void didUpdateWidget(covariant EqualizerBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      widget.isPlaying ? _start() : _stop();
    }
  }

  void _start() {
    for (final c in _controllers) {
      c.repeat(reverse: true);
    }
  }

  void _stop() {
    for (final c in _controllers) {
      c.stop();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_controllers.length, (i) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.5),
            child: AnimatedBuilder(
              animation: _controllers[i],
              builder: (_, __) => Container(
                width: 3,
                height: widget.height * _controllers[i].value,
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
