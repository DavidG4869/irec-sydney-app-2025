import 'dart:convert';
import 'package:irec_sydney_app/models/category.dart';
import 'package:irec_sydney_app/models/sermon.dart';
import 'package:irec_sydney_app/services/base_http_svc.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:http/http.dart' as http;

class SermonService extends BaseHttpService{
  final RemoteConfigService remoteConfigService;
  final String _sermonListUrl;
  final String _sermonApiUrl;
  final String _baseApiUrl;
  final List<Sermon> _sermonList;
  bool _canLoadMore = true;
   
  SermonService(http.Client client, {required this.remoteConfigService})
      : _sermonListUrl = remoteConfigService.sermonListApiUrl,
        _sermonApiUrl = remoteConfigService.sermonApiUrl,
        _sermonList = [], 
        _baseApiUrl = remoteConfigService.baseApiUrl,
        super(httpClient: client);
  

  Future<List<Sermon>> getSermonList(int offset, [int? category]) async {
   
    if(!_canLoadMore){
      return _sermonList;
    }

    String url = _sermonListUrl.replaceAll("{offset}", offset.toString());
    if(category != null){
      url = "$url&categories=$category";
    }

    final response = await callApi(url);
    
    var listJson = jsonDecode(response) as List;
    _canLoadMore = listJson.isNotEmpty;
    for (var item in listJson) {
      _sermonList.add(Sermon.fromJson(item));
    }
    return _sermonList;
  }

  Future<Sermon> getSermon(int id) async {

    final url = _sermonApiUrl.replaceAll("{id}", id.toString());
    final response = await callApi(url);
    Sermon sermon = Sermon.fromJson(jsonDecode(response));
    sermon.content = "<div style='${remoteConfigService.sermonInlineStyle}'>${sermon.content}</div>";
    return sermon;

  }

  Future<List<SermonCategory>> getSermonCategories() async {

    List<SermonCategory> cats = [];
    cats.add(SermonCategory(id: -1, name: 'Semua'));
    final String url = "${_baseApiUrl}categories";
    final String response = await callApi(url);
    final jsonList = jsonDecode(response) as List;
    for (var item in jsonList) {

       SermonCategory cat = SermonCategory.fromJson(item);
       List ignoredIds =  remoteConfigService.hiddenCategoryIds;
       if(!ignoredIds.contains(cat.id)) {
         cats.add(cat);
       }
    }

    return cats;
  }

  void clear() {
    _canLoadMore = true;
    _sermonList.clear();
  }

}