
import 'package:irec_sydney_app/utils/html_utils.dart';

class SermonCategory {
   late int _id;
   late String _name;

   int get id => _id;
   String get name => _name;

   SermonCategory.fromJson(Map<String, dynamic> json){
      _id = json["id"];
      _name = HtmlUtils.unescape(json["name"]);
   }

   SermonCategory({required int id, required String name}): 
        _id = id, _name = name;
}