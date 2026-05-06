import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:netflix_app/repository/api/api_client.dart';
import 'package:netflix_app/repository/api/model/Get_Search_Model.dart';
class GetSearchModelApi {
  final ApiClient apiClient = ApiClient();

  Future<GetSearchModel> get(String language) async {
    String query = "stranger";

    if (language == "fr") query = "etranger";
    if (language == "ar") query = "غريب";

    final api =
        "/search/?query=$query&offset=0&limit_titles=50&limit_suggestions=20&lang=$language";

    print("API CALL: $api");
    final response = await apiClient.invokeAPI(api, 'GET', {});

    return GetSearchModel.fromJson(jsonDecode(response.body));
  }
}
