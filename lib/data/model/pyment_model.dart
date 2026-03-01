// To parse this JSON data, do
//
//     final paymentModel = paymentModelFromJson(jsonString);

import 'dart:convert';

PaymentModel paymentModelFromJson(String str) => PaymentModel.fromJson(json.decode(str));

String paymentModelToJson(PaymentModel data) => json.encode(data.toJson());

class PaymentModel {
  bool success;
  List<Datum> data;

  PaymentModel({
    required this.success,
    required this.data,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
    success: json["success"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String? image;
  String title;
  String description;
  DateTime createdAt;
  DateTime updatedAt;
  List<PaymentwayInput> paymentwayInput;

  Datum({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.paymentwayInput,
  });
  @override
  String toString() {
    return 'Datum{id: $id, title: $title, description: $description, image: $image, paymentwayInput: $paymentwayInput}';
  }
  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    image: json["image"],
    title: json["title"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    paymentwayInput: List<PaymentwayInput>.from(json["paymentway_input"].map((x) => PaymentwayInput.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "title": title,
    "description": description,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "paymentway_input": List<dynamic>.from(paymentwayInput.map((x) => x.toJson())),
  };
}

class PaymentwayInput {
  int id;
  int paymentwayId;
  String type;
  String name;
  DateTime createdAt;
  DateTime updatedAt;

  PaymentwayInput({
    required this.id,
    required this.paymentwayId,
    required this.type,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentwayInput.fromJson(Map<String, dynamic> json) => PaymentwayInput(
    id: json["id"],
    paymentwayId: json["paymentway_id"],
    type: json["type"],
    name: json["name"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "paymentway_id": paymentwayId,
    "type": type,
    "name": name,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  }; @override
  String toString() {
    return 'PaymentwayInput{id: $id, paymentwayId: $paymentwayId, type: $type, name: $name}';
  }
}
