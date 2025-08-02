import 'package:flutter/material.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';
import 'package:irec_sydney_app/models/remote_model.dart';
import 'package:irec_sydney_app/widgets/relay_tile.dart';

class RelayPage extends StatelessWidget {
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();

  RelayPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    List<RemoteModel> data = _remoteSvc.resourcesPage;

    return Scaffold(
        appBar: const GriiAppBar(title: Text('Resources')),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: isPortrait ? const EdgeInsets.symmetric(horizontal: 20) : const EdgeInsets.all(20),
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return RelayTile(data: data[index]);
                  }),
            ),
          ),
        ));
  }
}
