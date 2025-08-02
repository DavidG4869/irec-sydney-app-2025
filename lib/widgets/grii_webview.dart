// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
// Import for iOS features.
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class GriiWebView extends StatefulWidget {
  const GriiWebView({Key? key, required this.content, this.getWebviewHeight}) : super(key: key);

  final String content;
  final Function(double)? getWebviewHeight;

  @override
  State<GriiWebView> createState() => _GriiWebViewState();
}

class _GriiWebViewState extends State<GriiWebView> {
  late final WebViewController _wvController;

  Future _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not lauch $url';
    }
  }

  @override
  void initState() {
    super.initState();
    var html = """<!DOCTYPE html>
    <html>
      <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
      <body style='"margin: 0; padding: 0;'>
        <div>
          ${widget.content}
        </div>
      </body>
    </html>""";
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
      ..loadHtmlString(html)
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: (String url) async {
        var heightStr = await _wvController.runJavaScriptReturningResult('document.documentElement.scrollHeight;');
        double height = double.parse(heightStr.toString());
        if (widget.getWebviewHeight != null) {
          widget.getWebviewHeight!(height);
        }}, 
      //   onNavigationRequest: (NavigationRequest request) async {
      //   await _launchURL(request.url);
      //   return NavigationDecision.prevent;
      // }
      ));
    _wvController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _wvController);
  }
}
