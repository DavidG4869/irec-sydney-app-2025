import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class AppNav {
  final BuildContext context;
  final List<String> appNames;
  final String alertMessage;
  final String appLink;
  final String? playStoreUrl;
  final String? appStoreUrl;

  AppNav({
    required this.context,
    required this.appLink,
    required this.appNames,
    required this.alertMessage,
    this.playStoreUrl = '',
    this.appStoreUrl = '',
  });

  static Future launchApp(BuildContext context, String appLink, {bool standardApp = false}) async {
    if (standardApp) {
      await launchUrl(Uri.parse(appLink), mode: LaunchMode.externalApplication);
      return;
    }
    AppNav? appNav;
    if (appLink.startsWith("zoomus")) {
      appNav = ZoomNavigator(context, appLink);
    } else if (appLink.startsWith("fb://")) {
      appNav = FacebookNavigator(context, appLink);
    } else if (appLink.startsWith("twitter://")) {
      appNav = TwitterNavigator(context, appLink);
    } else if (appLink.startsWith("instagram://")) {
      appNav = InstagramNavigator(context, appLink);
    } else if (appLink.startsWith("pelitalink://")) {
      appNav = PelitaNavigator(context, appLink);
    }

    await appNav!._openAppLink();
  }

  @protected
  Future _openAppLink() async {
    bool canOpen = false;
    await Future.forEach(appNames, (item) async {
      bool supported = await canLaunchUrl(Uri.parse(item));
      canOpen = canOpen || supported;
    });

    if (canOpen) {
      await launchUrl(Uri.parse(appLink));
    } else if (appStoreUrl != null || playStoreUrl != null) {
      Platform.isAndroid ? await launchUrl(Uri.parse(playStoreUrl!)) : await launchUrl(Uri.parse(appStoreUrl!));
    } else {
      if (context.mounted) {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Error'),
                content: Text(alertMessage),
                actions: [
                  TextButton(
                      //style: flatButtonStyle,
                      child: const Text('OK'),
                      onPressed: () {
                        if (!context.mounted) return;
                        Navigator.of(context).pop();
                      })
                ],
              );
            });
      }
    }
  }
}

class ZoomNavigator extends AppNav {
  ZoomNavigator(BuildContext context, String appLink)
      : super(
            context: context,
            appLink: appLink,
            appNames: ["us.zoom.videomeetings", "zoomus://"],
            alertMessage: 'Silakan instal applikasi Zoom');
}

class FacebookNavigator extends AppNav {
  FacebookNavigator(BuildContext context, String appLink)
      : super(
            context: context,
            appLink: appLink,
            appNames: ["com.facebook.katana", "com.facebook.lite", "fb://"],
            alertMessage: 'Silakan instal applikasi Facebook');
}

class TwitterNavigator extends AppNav {
  TwitterNavigator(BuildContext context, String appLink)
      : super(
            context: context,
            appLink: appLink,
            appNames: ["com.twitter.android", "twitter://"],
            alertMessage: 'Silakan instal applikasi Twitter');
}

class InstagramNavigator extends AppNav {
  InstagramNavigator(BuildContext context, String appLink)
      : super(
            context: context,
            appLink: appLink,
            appNames: ["com.instagram.android", "instagram://"],
            alertMessage: 'Silakan instal applikasi Instagram');
}

class PelitaNavigator extends AppNav {
  PelitaNavigator(BuildContext context, String appLink)
      : super(
            context: context,
            appLink: appLink,
            appNames: ["net.pelita.applink", "pelitalink://"],
            alertMessage: 'Silakan instal applikasi Pelita',
            playStoreUrl: 'https://play.google.com/store/apps/details?id=net.pelita.app&hl=en_AU&gl=US',
            appStoreUrl: 'https://apps.apple.com/au/app/pelita-ministry-app/id1549987065');
}
