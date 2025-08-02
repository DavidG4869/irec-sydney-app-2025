import 'package:flutter/material.dart';

class RelayCard extends StatelessWidget {
  final String title;
  final IconData? icon;
  final double iconSize;
  final double height;
  final FontWeight? iconBold;
  final Future<dynamic> Function() onClick;

  const RelayCard(
      {required this.title,
      this.icon,
      required this.onClick,
      this.iconSize= 30,
      this.height= 70,
      this.iconBold,
      key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
          height: height,
          margin: const EdgeInsets.only(bottom: 25),
          decoration: BoxDecoration(
            color: const Color(0xff4697b8),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
              child: RichText(
            text: TextSpan(children: [
               WidgetSpan(alignment: PlaceholderAlignment.middle, child: Text(_iconText, style: _iconStyle)),
               TextSpan(text: title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20))
            ]),
          ))),
    );
  }

  String get _iconText => icon != null ? String.fromCharCode(icon!.codePoint) : '';
  TextStyle get _iconStyle => TextStyle(fontWeight: iconBold,
                          color: Colors.white, fontSize: iconSize, fontFamily: icon != null ? icon!.fontFamily : '');
}
