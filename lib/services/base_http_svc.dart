import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

class BaseHttpService {

  final Client httpClient;

  BaseHttpService({required this.httpClient});

  @protected
  Future<String> callApi(String url, [String? method]) async{

    final response = await httpClient.get(Uri.parse(url));
    if (response.statusCode != 200){
        throw ClientException('Failed to load story with id $url');
    }

    return response.body;
  }
}