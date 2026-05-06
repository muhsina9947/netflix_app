import 'dart:convert';

GetSearchModel getSearchModelFromJson(String str) =>
    GetSearchModel.fromJson(json.decode(str));

class GetSearchModel {
  List<Title> titles;

  GetSearchModel({required this.titles});

  factory GetSearchModel.fromJson(Map<String, dynamic> json) {
    return GetSearchModel(
      titles: json["titles"] == null
          ? []
          : List<Title>.from(
              json["titles"].map((x) => Title.fromJson(x))),
    );
  }
}

class Title {
  TitleSummary? summary;
  JawSummary? jawSummary;

  Title({this.summary, this.jawSummary});

  factory Title.fromJson(Map<String, dynamic> json) {
    return Title(
      summary: json["summary"] != null
          ? TitleSummary.fromJson(json["summary"])
          : null,
      jawSummary: json["jawSummary"] != null
          ? JawSummary.fromJson(json["jawSummary"])
          : null,
    );
  }
}

class TitleSummary {
  int id;
  String type;

  TitleSummary({required this.id, required this.type});

  factory TitleSummary.fromJson(Map<String, dynamic> json) {
    return TitleSummary(
      id: json["id"] ?? 0,
      type: json["type"] ?? "",
    );
  }
}

class JawSummary {
  String title;
  int releaseYear;
  String? synopsis;
  List<Cast> cast;
  BackgroundImage? backgroundImage;

  JawSummary({
    required this.title,
    required this.releaseYear,
    this.synopsis,
    required this.cast,
    this.backgroundImage,
  });

  factory JawSummary.fromJson(Map<String, dynamic> json) {
    return JawSummary(
      title: json["title"] ?? "",
      releaseYear: json["releaseYear"] ?? 0,
      synopsis: json["synopsis"],
      cast: json["cast"] == null
          ? []
          : List<Cast>.from(
              json["cast"].map((x) => Cast.fromJson(x))),
      backgroundImage: json["backgroundImage"] != null
          ? BackgroundImage.fromJson(json["backgroundImage"])
          : null,
    );
  }
}

class Cast {
  String name;

  Cast({required this.name});

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      name: json["name"] ?? "",
    );
  }
}

class BackgroundImage {
  String url;

  BackgroundImage({required this.url});

  factory BackgroundImage.fromJson(Map<String, dynamic> json) {
    return BackgroundImage(
      url: json["url"] ?? "",
    );
  }
}