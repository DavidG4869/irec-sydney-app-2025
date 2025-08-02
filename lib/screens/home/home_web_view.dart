import 'package:flutter/material.dart';
import 'package:irec_sydney_app/widgets/grii_webview.dart';

class HomeWebView extends StatefulWidget {
  final String title;
  final String html;
  final Color color;

  const HomeWebView({super.key, required this.title, required this.html, required this.color});

  @override
  HomeWebViewState createState() => HomeWebViewState();
}

class HomeWebViewState extends State<HomeWebView> {
  Color? wColor;
  String? wFeedUrl;
  String? wTitle;
  double _height = 0.0;

  _setHeight(double wvHeight) {
    setState(() {
      if (wvHeight > 0) {
        _height = wvHeight + 45;
      }
    });
  }

  @override
  void initState() {
    wColor = widget.color;
    wFeedUrl = widget.html;
    wTitle = widget.title;
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: wColor,
      padding: const EdgeInsets.all(10),
      height: _height > 200 ? _height : 70,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(wTitle!,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              )),
          const SizedBox(height: 8),
          Expanded(
            child: GriiWebView(content: wFeedUrl!, getWebviewHeight: _setHeight),
          ),
        ],
      ),
    );
  }
}
