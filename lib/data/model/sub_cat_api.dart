import 'dart:convert';

class SubCategoryApiModel {
  int id;
  String title;
  String image;
  List<Product> products;

  SubCategoryApiModel({
    required this.id,
    required this.title,
    required this.image,
    required this.products,
  });

  factory SubCategoryApiModel.fromRawJson(String str) =>
      SubCategoryApiModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubCategoryApiModel.fromJson(Map<String, dynamic> json) =>
      SubCategoryApiModel(
        id: json["id"],
        title: json["title"],
        image: json["image"],
        products: List<Product>.from(
            json["products"].map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
      };
}

class Product {
  int id;
  String title;
  String description;
  int price;
  List<String> images;
  DateTime createdAt;
  DateTime updatedAt;
  int subCategoryId;
  int ownerId;
  int brandId;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
    required this.subCategoryId,
    required this.ownerId,
    required this.brandId,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        price: json["price"],
        images: List<String>.from(json["images"].map((x) => x)),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        subCategoryId: json["sub__category_id"],
        ownerId: json["owner_id"],
        brandId: json["brand_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "price": price,
        "images": List<dynamic>.from(images.map((x) => x)),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "sub__category_id": subCategoryId,
        "owner_id": ownerId,
        "brand_id": brandId,
      };
}
