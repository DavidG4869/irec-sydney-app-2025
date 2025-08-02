import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:wakelock/wakelock.dart';

class AudioPlayout extends StatefulWidget {
  // Audio url to play
  final String url;
  final String subtitle;

  const AudioPlayout({required this.url, required this.subtitle, Key? key}) : super(key: key);

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<AudioPlayout> with WidgetsBindingObserver {
  final _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
    ));
    _init();
    Wakelock.enable();
  }

  Future<void> _init() async {
    // Inform the operating system of our app's audio attributes etc.
    // We pick a reasonable default for an app that plays speech.
    final session = await AudioSession.instance;

    await session.configure(const AudioSessionConfiguration.speech());
    // Listen to errors during playback.
    _player.playbackEventStream.listen((event) {}, onError: (Object e, StackTrace stackTrace) {
      print('A stream error occurred: $e');
    });
    // Try to load audio from a source and catch any errors.
    try {
      await _player.setAudioSource(AudioSource.uri(Uri.parse(widget.url)));
    } catch (e) {
      print("Error loading audio source: $e");
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Release decoders and buffers back to the operating system making them
    // available for other apps to use.
    _player.dispose();
    Wakelock.disable();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // Release the player's resources when not in use. We use "stop" so that
      // if the app resumes later, it will still remember what position to
      // resume from.
      _player.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.grey[900], child: ControlButtons(_player, widget.subtitle));
  }
}

/// Displays the play/pause button and volume/speed sliders.
class ControlButtons extends StatelessWidget {
  final AudioPlayer player;
  final String subtitle;
  final String title = "Grii Sydney App";
  const ControlButtons(this.player, this.subtitle, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PlayerState>(
        stream: player.playerStateStream,
        builder: (context, snapshot) {
          final playerState = snapshot.data;
          final processingState = playerState?.processingState;
          final isPlaying = playerState?.playing == true;
          final isLoading = processingState == ProcessingState.loading || processingState == ProcessingState.buffering;
          return Container(
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.fromLTRB(0.0, 11.0, 0.0, 0.0),
                      margin: const EdgeInsets.all(7.0),
                      child: Stack(
                        children: <Widget>[
                          IconButton(
                            padding: const EdgeInsets.all(0.0),
                            splashColor: Colors.transparent,
                            icon: Icon(
                              isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                              color: Colors.white,
                              size: 47,
                            ),
                            onPressed: () {
                              if (isPlaying) {
                                player.pause();
                              } else {
                                player.play();
                              }
                            },
                          ),
                          isLoading
                              ? const Positioned.fill(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation(Colors.white),
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.fromLTRB(7.0, 11.0, 5.0, 3.0),
                            child: Text(title, style: TextStyle(fontSize: 11, color: Colors.grey[100])),
                          ),
                          Container(
                            padding: const EdgeInsets.fromLTRB(7.0, 0.0, 5.0, 0.0),
                            child: Text(subtitle, style: TextStyle(fontSize: 19, color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 15.0,
                ),
                isPlaying
                    ? Container(
                        child: Center(
                          child: MaterialButton(
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Icon(
                                  Icons.fiber_smart_record,
                                  color: Colors.redAccent,
                                ),
                                Text(
                                  " LIVE",
                                  style: TextStyle(color: Colors.redAccent),
                                ),
                              ],
                            ),
                            onPressed: () {},
                          ),
                        ),
                      )
                    : Slider(
                        activeColor: Colors.white,
                        value: 0.0,
                        onChanged: (double value) {
                          player.seek(Duration.zero);
                        },
                        min: 0.0,
                        max: 99,
                      ),
                isPlaying
                    ? Container()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Container(),
                          Container(
                            padding: EdgeInsets.fromLTRB(20, 5, 20, 10),
                            child: Text(
                              '00:00:00',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                            ),
                          ),
                        ],
                      )
              ],
            ),
          );
        });
  }
}
