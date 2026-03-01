// To parse this JSON data, do
//
//     final offersModel = offersModelFromJson(jsonString);

import 'dart:convert';

List<OffersModel> offersModelFromJson(String str) => List<OffersModel>.from(
  json.decode(str).map((x) => OffersModel.fromJson(x)),
);

String offersModelToJson(List<OffersModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class OffersModel {
  int id;
  String title;
  int level;
  String discription;
  int countMonth;
  String price;
  DateTime createdAt;
  DateTime updatedAt;

  OffersModel({
    required this.id,
    required this.title,
    required this.level,
    required this.discription,
    required this.countMonth,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OffersModel.fromJson(Map<String, dynamic> json) => OffersModel(
    id: json["id"],
    title: json["title"],
    level: json["level"],
    discription: json["discription"],
    countMonth: json["count_month"],
    price: json["price"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "level": level,
    "discription": discription,
    "count_month": countMonth,
    "price": price,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
