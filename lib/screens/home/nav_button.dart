import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NavButton extends StatelessWidget {
  final String title;
  final IconData iconData;
  final double size;
  final String path;
  final double paddingAdjustment;

  const NavButton({super.key, required this.title, required this.iconData, required this.size, required this.path, this.paddingAdjustment = 0.0});

  double get _platformSize => Platform.isAndroid ? size : size + 5;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: EdgeInsets.only(right: paddingAdjustment),
            child: IconButton(
                icon: Icon(
                  iconData,
                  size: _platformSize,
                  color: Colors.white,
                ),
                onPressed: () async => {
                      if (path.contains("http")) await launch(this.path) else Navigator.of(context).pushNamed(path)
                    }),
          ),
          const SizedBox(
            height: 3.0,
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12.0),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
