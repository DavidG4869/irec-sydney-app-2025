import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
// Import for iOS features.
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

// ignore: must_be_immutable
class VideoFeedWidget extends StatefulWidget {
  final String url;
  bool portrait = true;
  VideoFeedWidget({required this.url, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _VideoFeedWidget();
}

class _VideoFeedWidget extends State<VideoFeedWidget> {
  late WebViewController _wvController;

  @override
  void initState() {
    super.initState();
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }
    final WebViewController controller = WebViewController.fromPlatformCreationParams(params);
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url))
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: (String url) async {
        await _wvController.runJavaScript('''var anchors = document.getElementsByTagName("a");
                       var videos = document.getElementsByTagName("video");
                      if(anchors.length > 0 && anchors[0].text === "CLICK HERE") 
                         anchors[0].click();
                      else if(videos.length > 0)
                         videos[0].play();
                      anchors.length;''');
      }));
    _wvController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (BuildContext context, Orientation orientation) {
      widget.portrait = orientation == Orientation.portrait;
      return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          height: widget.portrait ? 400 : MediaQuery.of(context).size.height,
          child: WebViewWidget(controller: _wvController),
        ),
        Offstage(
          offstage: !widget.portrait,
          child: const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                'Petunjuk: Putar ponsel ke lanskap untuk video layar penuh.',
                style: TextStyle(fontSize: 20, color: Colors.white),
                textAlign: TextAlign.center,
              )),
        )
      ]);
    });
  }
}
