import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:netflix_app/repository/api/api_client.dart';
import 'package:netflix_app/repository/api/model/Get_Languages_Model.dart';

class GetLanguagesModelApi {
  final ApiClient apiClient = ApiClient();

  final String getlanguagesmodelapi = "/languages";

  Future<List<GetLanguagesModel>> get() async {
    Response response = await apiClient.invokeAPI(
      getlanguagesmodelapi,
      'GET',
      {},
    );

    if (kDebugMode) {
      print(response.body);
    }

    List data = jsonDecode(response.body);

    return data.map((e) => GetLanguagesModel.fromJson(e)).toList();
  }
}
