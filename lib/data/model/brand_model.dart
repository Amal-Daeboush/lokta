// To parse this JSON data, do
//
//     final brandModel = brandModelFromJson(jsonString);

import 'dart:convert';

BrandModel brandModelFromJson(String str) => BrandModel.fromJson(json.decode(str));

String brandModelToJson(BrandModel data) => json.encode(data.toJson());

class BrandModel {
    List<Brand> brands;

    BrandModel({
        required this.brands,
    });

    factory BrandModel.fromJson(Map<String, dynamic> json) => BrandModel(
        brands: List<Brand>.from(json["brands"].map((x) => Brand.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "brands": List<dynamic>.from(brands.map((x) => x.toJson())),
    };
}

class Brand {
    int id;
    String name;
    int subCategoryId;
    DateTime createdAt;
    DateTime updatedAt;
    Subcategory subcategory;

    Brand({
        required this.id,
        required this.name,
        required this.subCategoryId,
        required this.createdAt,
        required this.updatedAt,
        required this.subcategory,
    });

    factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        name: json["name"],
        subCategoryId: json["sub__category_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        subcategory: Subcategory.fromJson(json["subcategory"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sub__category_id": subCategoryId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "subcategory": subcategory.toJson(),
    };
}

class Subcategory {
    int id;
    String title;
    String image;
    DateTime createdAt;
    DateTime updatedAt;
    int categoryId;

    Subcategory({
        required this.id,
        required this.title,
        required this.image,
        required this.createdAt,
        required this.updatedAt,
        required this.categoryId,
    });

    factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        categoryId: json["category_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "category_id": categoryId,
    };
}
