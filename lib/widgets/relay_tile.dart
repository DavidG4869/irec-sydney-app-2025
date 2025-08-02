import 'package:flutter/material.dart';
import 'package:irec_sydney_app/models/remote_model.dart';
import 'package:irec_sydney_app/widgets/relay_card.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/constants.dart';
import '../utils/app_navigator.dart';

class RelayTile extends StatelessWidget {
  final RemoteModel data;
  const RelayTile({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
        visible: data.visible,
        child: RelayCard(
            icon: data.iconCode > 0 ? IconData(data.iconCode, fontFamily: data.iconType ?? Font.FaS) : null,
            iconSize: data.iconSize?.toDouble() ?? 30.0,
            iconBold: data.iconSize != null ? FontWeight.bold : null,
            title: data.title!,
            onClick: () async {
              switch (data.linkType) {
                case LinkType.http:
                  await launchUrl(Uri.parse(data.feedUrl));
                  break;
                case LinkType.app:
                  AppNav.launchApp(context, data.feedUrl);
                  break;
                case LinkType.route:
                  Navigator.of(context).pushNamed(data.feedUrl);
                  break;
              }
            }));
  }
}
