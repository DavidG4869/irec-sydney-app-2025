import 'package:flutter/material.dart';
import 'package:irec_sydney_app/screens/relay/audio_feed_widget.dart';
import 'package:irec_sydney_app/screens/relay/video_feed_widget.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';

class VideoAudioSelector extends StatefulWidget {
  final String videoUrl;
  final String audioUrl;
  final String title;
  final String? imageUrl;

  const VideoAudioSelector({super.key, required this.title, required this.videoUrl, required this.audioUrl, this.imageUrl});

  @override
  State<VideoAudioSelector> createState() => _VideoAudioSelectorState();
}

class _VideoAudioSelectorState extends State<VideoAudioSelector> {
  bool _portrait = true;
  bool _video = true;
  AudioFeedWidget? _audioWidget;

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (BuildContext context, Orientation orientation) {
      _portrait = orientation == Orientation.portrait;
      return Scaffold(
        appBar: _portrait ? GriiAppBar(title: Text(widget.title)) : null,
        body: _buildVideoAudioWidget(context),
        bottomNavigationBar: Visibility(
            visible: _portrait,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              MaterialButton(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(40), bottomLeft: Radius.circular(40)),
                    side: BorderSide(color: Colors.black)),
                color: _video ? const Color(0xff01587a) : Colors.white,
                height: 40.0,
                minWidth: MediaQuery.of(context).size.width * 0.47,
                onPressed: () {
                  setState(() {
                    _video = true;
                  });
                },
                child: Text('Video', style: TextStyle(color: _video ? Colors.white : Colors.black, fontSize: 20)),
              ),
              MaterialButton(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(topRight: Radius.circular(40), bottomRight: Radius.circular(40)),
                    side: BorderSide(color: Colors.black)),
                color: _video ? Colors.white : const Color(0xff01587a),
                height: 40.0,
                minWidth: MediaQuery.of(context).size.width * 0.47,
                onPressed: () {
                  setState(() {
                    _video = false;
                  });
                },
                child: Text('Audio', style: TextStyle(color: _video ? Colors.black : Colors.white, fontSize: 20)),
              ),
            ])),
      );
    });
  }

  Widget? _buildVideoAudioWidget(BuildContext context) {
    if (_video) {
      //clean audio widget properly
      if (_audioWidget != null) {
        _audioWidget = null;
      }
      return VideoFeedWidget(url: widget.videoUrl);
    } else {
      _audioWidget = AudioFeedWidget(url: widget.audioUrl, title: widget.title);
      return _audioWidget;
    }
  }
}
