import 'package:flutter/material.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';
import 'package:irec_sydney_app/widgets/relay_tile.dart';

class RelayOthersPage extends StatelessWidget {
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();
  RelayOthersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    var griiOthers = _remoteSvc.griiOthers;
    return Scaffold(
        appBar: const GriiAppBar(title: Text(' GRII Cabang lain')),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: isPortrait ? const EdgeInsets.symmetric(horizontal: 20) : const EdgeInsets.all(20),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: griiOthers.length,
                itemBuilder: (context, index) {
                  return RelayTile(data: griiOthers[index]);
                },
              ),
            ),
          ),
        ));
  }
}
