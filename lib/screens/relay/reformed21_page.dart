import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';

import 'video_audio_selector.dart';

class Reformed21Page extends StatefulWidget {
  const Reformed21Page({super.key});

  @override
  State<Reformed21Page> createState() => _Reformed21Page();
}

class _Reformed21Page extends State<Reformed21Page> {
  //with AutomaticKeepAliveClientMixin<Reformed21Page> {
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();
  @override
  Widget build(BuildContext context) {
    return VideoAudioSelector(
        title: 'Reformed 21', videoUrl: _remoteSvc.reformed21.feedUrl, audioUrl: _remoteSvc.reformed21Audio);
  }

  bool get wantKeepAlive => false;
}
