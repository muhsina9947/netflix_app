// To parse this JSON data, do
//
//     final getLanguagesModel = getLanguagesModelFromJson(jsonString);

import 'dart:convert';

List<GetLanguagesModel> getLanguagesModelFromJson(String str) => List<GetLanguagesModel>.from(json.decode(str).map((x) => GetLanguagesModel.fromJson(x)));

String getLanguagesModelToJson(List<GetLanguagesModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetLanguagesModel {
    String code;
    String name;

    GetLanguagesModel({
        required this.code,
        required this.name,
    });

    factory GetLanguagesModel.fromJson(Map<String, dynamic> json) => GetLanguagesModel(
        code: json["code"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "name": name,
    };
}
