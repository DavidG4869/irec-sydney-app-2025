import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'video_audio_selector.dart';

class KebaktianUmum extends StatefulWidget {
  const KebaktianUmum({super.key});

  @override
  State<KebaktianUmum> createState() => _KebaktianUmum();
}

class _KebaktianUmum extends State<KebaktianUmum> {
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();
  @override
  Widget build(BuildContext context) {
    return VideoAudioSelector(
        title: 'Relay Kebaktian Umum', videoUrl: _remoteSvc.liveFeedKu, audioUrl: _remoteSvc.griiAudioKULink);
  }
}
