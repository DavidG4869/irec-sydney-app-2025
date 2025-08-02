import 'package:intl/intl.dart';

class Sermon {

   late int _id;
   late DateTime _dateTime;
   late String _title;
   late String _content;
   late String _url;

   int get id => _id;
   String get title => _title;
   String get url => _url;

   String get date {
     final DateFormat formatter = DateFormat('dd MMM yyyy');
     return formatter.format(_dateTime);
   }

   String  get content => _content;
   set content(value){
     _content = value;
   }

   Sermon.fromJson(Map<String, dynamic> json){
     _id = json["id"];
     _title = json["title"]["rendered"];
     _dateTime = DateTime.parse(json["date"]);
     if(json["content"] != null){
        _content = json["content"]["rendered"];
     }

     if(json["link"] != null){
       _url = json["link"];
     }
   }
}