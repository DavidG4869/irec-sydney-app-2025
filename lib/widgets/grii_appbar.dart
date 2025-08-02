import 'package:flutter/material.dart';

class GriiAppBar extends StatefulWidget implements PreferredSizeWidget {
  final Widget title;
  final List<Widget>? actions;
  const GriiAppBar({required this.title, this.actions, Key? key}) : super(key: key);

  @override
  GriiAppBarState createState() => GriiAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(80);
}

class GriiAppBarState extends State<GriiAppBar> {
  @override
  Widget build(BuildContext context) {
    return Theme(
        data: Theme.of(context).copyWith(iconTheme: const IconThemeData(size: 30)),
        child: AppBar(
          centerTitle: true,
          toolbarHeight: 80,
          title: widget.title,
          actions: widget.actions,
          backgroundColor: const Color(0xff01587a),
          titleTextStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ));
  }
}
