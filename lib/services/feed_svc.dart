import 'dart:convert';
import 'package:irec_sydney_app/services/base_http_svc.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/models/feed.dart';
import 'package:irec_sydney_app/models/home_feed.dart';
import 'package:http/http.dart' as http;

class FeedServices extends BaseHttpService {
  final RemoteConfigService remoteConfigService;

  FeedServices(http.Client client, {required this.remoteConfigService}) : super(httpClient: client);

  Future<Feed> loadFeedData(String url) async {
    final response = await callApi(url);

    return Feed.fromJson(json.decode(response));
  }

  Future<HomeFeed> loadHomeFeed([bool? refresh]) async {
    await remoteConfigService.fetch();
    String announceUrl = remoteConfigService.announceApiUrl;

    // bool isRefresh = refresh ?? false;
    // if(announceUrl.isEmpty || isRefresh)
    // {
    //   await remoteConfigService.fetch();
    //   announceUrl = remoteConfigService.announceApiUrl;
    // }

    String scheduleUrl = remoteConfigService.scheduleApiUrl;

    var ft = await Future.wait<Feed>([loadFeedData(announceUrl), loadFeedData((scheduleUrl))]);
    return HomeFeed(ft);
  }
}
