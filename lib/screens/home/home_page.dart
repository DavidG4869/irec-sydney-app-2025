import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:irec_sydney_app/bloc/home_view_bloc.dart';
import 'package:irec_sydney_app/models/constants.dart';
import 'package:irec_sydney_app/models/home_feed.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/screens/home/home_web_view.dart';
import 'package:irec_sydney_app/screens/home/nav_button.dart';
import 'package:irec_sydney_app/services/autoupdate_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<Home> {
  HomeWebViewBloc? _bloc;
  late AutoUpdateService _autoUpdateSvc;

  @override
  void initState() {
    _autoUpdateSvc = svc<AutoUpdateService>();
    _autoUpdateSvc.checkUpdate(context);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bloc = svc<HomeWebViewBloc>();
  }

  @override
  void dispose() {
    _bloc?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: GriiAppBar(
            title: Image.asset(
              'images/griis_logo.png',
              fit: BoxFit.contain,
              height: 80,
            ),
            actions: <Widget>[
              if (Platform.isAndroid)
                PopupMenuButton(
                  onSelected: (result) {
                    switch (result) {
                      case 0:
                        _bloc?.refresh();
                        return;
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    const PopupMenuItem(
                      value: 0,
                      child: Text('Refresh App'),
                    )
                  ],
                )
              else if (Platform.isIOS)
                IconButton(icon: const Icon(CupertinoIcons.refresh), iconSize: 30, onPressed: () => _bloc?.refresh())
            ]),
        body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints viewport) => Container(
              color: Theme.of(context).primaryColor,
              height: viewport.maxHeight,
              child: SafeArea(
                child: Column(
                  children: [
                    Expanded(
                        flex: 8,
                        child: SingleChildScrollView(
                            padding: const EdgeInsets.all(10),
                            child: StreamBuilder(
                                stream: _bloc?.homeFeed,
                                builder: (BuildContext context, AsyncSnapshot<HomeFeed?> snapshot) {
                                  if (snapshot.hasData) {
                                    return Column(
                                      children: [
                                        HomeWebView(
                                          title: 'Pengumuman',
                                          color: Colors.white,
                                          html: snapshot.data!.announcement.content,
                                        ),
                                        const SizedBox(height: 30),
                                        HomeWebView(
                                          title: 'Jadwal',
                                          color: Colors.white,
                                          html: snapshot.data!.schedule.content,
                                        ),
                                      ],
                                    );
                                  }
                                  if (snapshot.hasError) {
                                    return Center(
                                        child: Text('Please connect to internet and refresh the page! ${snapshot.error}'));
                                  }
                                  return const Padding(
                                    padding: EdgeInsets.only(top: 250.0),
                                    child: Center(child: CircularProgressIndicator()),
                                  );
                                }))),
                    Container(
                      padding: const EdgeInsets.all(15),
                      height: 120,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const NavButton(
                            iconData: IconData(0xe800, fontFamily: Font.LiveStream),
                            title: 'Resources',
                            size: 24.0,
                            paddingAdjustment: 15.0,
                            path: '/resources',
                          ),
                          const NavButton(
                            iconData: IconData(0xf518, fontFamily: Font.FaS),
                            title: 'Ringkasan Khotbah',
                            size: 28.0,
                            paddingAdjustment: 5.0,
                            path: '/sermon-list',
                          ),
                          const NavButton(
                              iconData: IconData(0xf2b9, fontFamily: Font.FaR),
                              title: 'Kontak',
                              size: 28.0,
                              path: '/contact'),
                          NavButton(
                              iconData: const IconData(0xe801, fontFamily: Font.Offering),
                              title: 'persembahan',
                              size: 24.0,
                              path: _bloc!.offeringUrl.isEmpty ? "https://www.griisydney.org/persembahan/" : _bloc!.offeringUrl),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ));
  }
}
