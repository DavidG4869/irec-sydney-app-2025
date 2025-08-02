
import 'dart:async';

import 'package:irec_sydney_app/services/feed_svc.dart';
import 'package:irec_sydney_app/models/home_feed.dart';

class HomeWebViewBloc{

   final FeedServices feedService;
   // ignore: close_sinks
   late StreamController<HomeFeed?> _dataFeed;

  Stream<HomeFeed?> get homeFeed => _dataFeed.stream;
  String get offeringUrl => feedService.remoteConfigService.oferringUrl;

  HomeWebViewBloc({required this.feedService})
  {
    _dataFeed = StreamController<HomeFeed?>.broadcast();
    _loadHomeFeed();
  }
  
  void refresh()
  {
    _dataFeed.sink.add(null);
    _loadHomeFeed(true);
  }
  
  void _loadHomeFeed([bool? refresh]) async 
  {
    try
    {
        var hfeed = await feedService.loadHomeFeed(refresh);
        _dataFeed.sink.add(hfeed);
    }
    catch (e)
    {
      _dataFeed.addError('Something is wrong !!');
    }
  }

  void dispose()
  {
    _dataFeed.close();
  }
}