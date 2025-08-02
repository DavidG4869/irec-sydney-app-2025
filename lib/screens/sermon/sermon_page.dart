import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:irec_sydney_app/models/sermon.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/sermon_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';
import 'package:irec_sydney_app/widgets/grii_webview.dart';
import 'package:share_plus/share_plus.dart';

class SermonPage extends StatefulWidget {
  final int sermonId;
  const SermonPage({required this.sermonId, key}) : super(key: key);

  @override
  State<SermonPage> createState() => _SermonPageState();
}

class _SermonPageState extends State<SermonPage> {
  SermonService? _sermonSvc;
  late Sermon _sermonData;

  @override
  void didChangeDependencies() {
    _sermonSvc = svc<SermonService>();

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GriiAppBar(
        title: const Text('Ringkasan Khotbah'),
        actions: [
          IconButton(
              icon: Platform.isAndroid
                  ? const Icon(Icons.share)
                  : const Icon(CupertinoIcons.share),
              iconSize: 30,
              onPressed: () {
                Share.share(_sermonData.url, subject: _sermonData.title);
              }),
        ],
      ),
      body: FutureBuilder(
        future: _sermonSvc?.getSermon(widget.sermonId),
        builder: (BuildContext context, AsyncSnapshot<Sermon> snapshot) {
          if (snapshot.hasData) {
            _sermonData = snapshot.data!;
            return SafeArea(
              child: Column(
                children: [
                  Center(
                    child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(snapshot.data!.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 22))),
                  ),
                  Center(
                    child: Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Text(snapshot.data!.date,
                            style: const TextStyle(fontSize: 18))),
                  ),
                  Expanded(
                    child: GriiWebView(content: snapshot.data!.content),
                  )
                ],
              ),
            );
          }
          if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
