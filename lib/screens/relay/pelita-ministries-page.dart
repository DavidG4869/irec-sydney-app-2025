import 'package:flutter/material.dart';
import 'package:irec_sydney_app/models/constants.dart';
import 'package:irec_sydney_app/widgets/relay_card.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';
import 'package:irec_sydney_app/utils/app_navigator.dart';
import 'package:url_launcher/url_launcher.dart';

class PelitaMinistriesPage extends StatelessWidget {
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();
  final IconData icon = const IconData(0xe800, fontFamily: Font.LiveStream);
  PelitaMinistriesPage({Key? key}) : super(key: key);

  final Map<String, IconData> iconMap = {
    'pemuda': const IconData(59650, fontFamily: Font.Pelita),
    'wanita': const IconData(59648, fontFamily: Font.Pelita),
    'cantatedeo': const IconData(59649, fontFamily: Font.Pelita),
  };
  @override
  Widget build(BuildContext context) {
    bool isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    return Scaffold(
        appBar: const GriiAppBar(title: Text(' Pelita Ministries')),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: isPortrait ? const EdgeInsets.symmetric(horizontal: 20) : EdgeInsets.all(20),
              child: ListView(
                shrinkWrap: true,
                children: [
                  RelayCard(
                    icon: iconMap['pemuda']!,
                    title: '   Pelita Pemuda',
                    iconSize: 37,
                    height: 60,
                    iconBold: FontWeight.bold,
                    onClick: () async => await AppNav.launchApp(context, _remoteSvc.pelitaYouthUrl,
                        standardApp: await canLaunchUrl(Uri.parse(_remoteSvc.pelitaYouthUrl))),
                  ),
                  RelayCard(
                    icon: iconMap['wanita']!,
                    title: '   Pelita Wanita',
                    iconSize: 37,
                    height: 60,
                    iconBold: FontWeight.bold,
                    onClick: () async => await AppNav.launchApp(context, _remoteSvc.pelitaWanitaUrl,
                        standardApp: await canLaunchUrl(Uri.parse(_remoteSvc.pelitaWanitaUrl))),
                  ),
                  RelayCard(
                    icon: iconMap['cantatedeo']!,
                    title: '   Cantate Deo',
                    iconSize: 37,
                    height: 60,
                    iconBold: FontWeight.bold,
                    onClick: () async => await AppNav.launchApp(context, _remoteSvc.pelitaCantatedeoUrl,
                        standardApp: await canLaunchUrl(Uri.parse(_remoteSvc.pelitaCantatedeoUrl))),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
