import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:irec_sydney_app/widgets/audio_playout.dart';

class AudioFeedWidget extends StatefulWidget {
  final String url;
  final String title;

  const AudioFeedWidget({super.key, required this.url, required this.title});

  @override
  State<AudioFeedWidget> createState() => _AudioFeedWidgetState();
}

class _AudioFeedWidgetState extends State<AudioFeedWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center, children: [AudioPlayout(url: widget.url, subtitle: widget.title)]);
  }
}
