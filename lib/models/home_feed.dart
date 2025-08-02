import 'package:irec_sydney_app/models/feed.dart';

class HomeFeed{
  late List<Feed> _feeds;

  Feed get announcement => _feeds[0];
  Feed get schedule => _feeds[1];
  
  HomeFeed(List<Feed> feeds){
    _feeds = feeds;
  }
}