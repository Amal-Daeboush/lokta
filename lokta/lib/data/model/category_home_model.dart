import 'dart:convert';

class CategoryHomeModel {
    int id;
    String name;
    dynamic imag;
    DateTime createdAt;
    DateTime updatedAt;
    List<SubCategory> subCategory;

    CategoryHomeModel({
        required this.id,
        required this.name,
        required this.imag,
        required this.createdAt,
        required this.updatedAt,
        required this.subCategory,
    });

    factory CategoryHomeModel.fromRawJson(String str) => CategoryHomeModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CategoryHomeModel.fromJson(Map<String, dynamic> json) => CategoryHomeModel(
        id: json["id"],
        name: json["name"],
        imag: json["imag"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        subCategory: List<SubCategory>.from(json["sub_category"].map((x) => SubCategory.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "imag": imag,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "sub_category": List<dynamic>.from(subCategory.map((x) => x.toJson())),
    };
}

class SubCategory {
    int id;
    String title;
    String image;
    DateTime createdAt;
    DateTime updatedAt;
    int categoryId;

    SubCategory({
        required this.id,
        required this.title,
        required this.image,
        required this.createdAt,
        required this.updatedAt,
        required this.categoryId,
    });

    factory SubCategory.fromRawJson(String str) => SubCategory.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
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
