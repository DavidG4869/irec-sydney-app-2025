import 'dart:convert';

class RemoteModel {
  late String _feedUrl;
  late int _iconCode;
  late String? _title;
  late String? _iconType;
  late int? _iconSize;
  bool _visible = true;

  String get feedUrl => _feedUrl;
  bool get visible => _visible;
  int get iconCode => _iconCode;
  String? get title => _title;
  String? get iconType => _iconType;
  bool get isAppUrl => !_feedUrl.startsWith("http");
  int? get iconSize => _iconSize;

  LinkType get linkType {
    if (feedUrl.startsWith("http")) return LinkType.http;
    if (feedUrl.startsWith("/")) return LinkType.route;
    return LinkType.app;
  }

  RemoteModel._(Map<String, dynamic> map) {
    _feedUrl = map["feedUrl"];
    _visible = map["visible"];
    _iconCode = map.containsKey("iconCode") ? (int.tryParse(map["iconCode"], radix: 16) ?? 0) : 0;
    _iconType = map.containsKey("iconType") ? map["iconType"] : null;
    _title = map["title"];
    _iconSize = map["iconSize"];
  }
  static RemoteModel fromJsonString(String jsonString) {
    Map<String, dynamic> map = json.decode(jsonString);
    return RemoteModel._(map);
  }

  static List<RemoteModel> fromJsonList(String jsonString) {
    List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((data) => RemoteModel._(data)).toList();
  }
}

enum LinkType { app, http, route }
