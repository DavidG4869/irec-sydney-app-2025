class Feed {
  late String _title;
  late String _content;

  String get title => _title;
  String get content => _content;

  Feed.fromJson(Map<String, dynamic> json){
     _title = json['title']['rendered'];
     _content = json['content']['rendered'];
  }
}