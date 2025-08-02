import 'package:flutter/material.dart';
import 'package:irec_sydney_app/utils/app_navigator.dart';

class ContactIcon {
  IconData icon;
  String actionUrl;
  bool visible;

  static const _StandardApp = ['mailto:', 'tel://', 'sms:', 'https://'];
  bool get standardApp {
    for (var link in _StandardApp) {
      if (actionUrl.startsWith(link)) {
        return true;
      }
    }
    return false;
  }

  ContactIcon({required this.icon, this.actionUrl = '', this.visible=true});
}

class ContactCard extends StatelessWidget {
  final String title;
  final List<ContactIcon> icons;
  final bool imageOnly;

  const ContactCard(
      {Key? key,
      required this.title,
      required this.icons,
      this.imageOnly = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageOnly) {
      return  Container(
          color: Colors.white,
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.only(top: 30, bottom: 30, left: 25.0),
          child: Center(
            child: Wrap(
              children: [
                for (var iconData in icons)
                  if(iconData.visible)
                    buildImageIcon(iconData, context),
              ],
            ),
          ));
    } else {
      return Container(
          color: Colors.white,
          child: ListTile(
              contentPadding: const EdgeInsets.only(top: 30, bottom: 30, left: 25.0),
              dense: true,
              title: Text(title,
                  style: const TextStyle(fontSize: 18, color: Colors.black),
                  textAlign: TextAlign.left),
              trailing: Wrap(spacing: -20, children: [
                for (var iconData in this.icons)
                  if(iconData.visible)
                    buildImageIcon(iconData, context),
              ])));
    }
  }

  Widget buildImageIcon(ContactIcon iconData, BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            color: const Color(0xff4697b8), borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.only(left: 8, right: 30),
        constraints: const BoxConstraints(maxHeight: 45, maxWidth: 45),
        child: IconButton(
          icon: Icon(iconData.icon, color: Colors.white, size: 23),
          onPressed: () async => await AppNav.launchApp(
              context, iconData.actionUrl,
              standardApp: iconData.standardApp),
        ));
  }
}
