import 'dart:convert';

class MyProductModel {
    int id;
    String title;
    int price;
    String currency;
    String status;
    List<String> images;
    String subscriptionPrice;
    String description;
    String city;
    int subCategoryId;
    String subCategory;
    String brand;
    int offerId;
    int ownerId;
    PaymentDetails paymentDetails;
    Dates dates;

    MyProductModel({
        required this.id,
        required this.title,
        required this.price,
        required this.currency,
        required this.status,
        required this.images,
        required this.subscriptionPrice,
        required this.description,
        required this.city,
        required this.subCategoryId,
        required this.subCategory,
        required this.brand,
        required this.offerId,
        required this.ownerId,
        required this.paymentDetails,
        required this.dates,
    });

    factory MyProductModel.fromRawJson(String str) =>
        MyProductModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MyProductModel.fromJson(Map<String, dynamic> json) =>
        MyProductModel(
            id: json["id"] ?? 0,
            title: json["title"] ?? "",
            price: json["price"] ?? 0,
            currency: json["currency"] ?? "",
            status: json["status"] ?? "",
            images: json["images"] != null
                ? List<String>.from(json["images"].map((x) => x ?? ""))
                : [],
            subscriptionPrice: json["subscription_price"]?.toString() ?? "0",
            description: json["description"] ?? "",
            city: json["city"] ?? "",
            subCategoryId: json["sub_category_id"] ?? 0,
            subCategory: json["sub_category"] ?? "",
            brand: json["brand"] ?? "",
            offerId: json["offer_id"] ?? 0,
            ownerId: json["owner_id"] ?? 0,
            paymentDetails: json["payment_details"] != null
                ? PaymentDetails.fromJson(json["payment_details"])
                : PaymentDetails(
                method: "",
                inputs: {},
                verificationStatus: VerificationStatus.UNVERIFIED_PHONE),
            dates: json["dates"] != null
                ? Dates.fromJson(json["dates"])
                : Dates(startDate: null, endDate: null, remainingDays: null),
        );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "price": price,
        "currency": currency,
        "status": status,
        "images": List<dynamic>.from(images.map((x) => x)),
        "subscription_price": subscriptionPrice,
        "description": description,
        "city": city,
        "sub_category_id": subCategoryId,
        "sub_category": subCategory,
        "brand": brand,
        "offer_id": offerId,
        "owner_id": ownerId,
        "payment_details": paymentDetails.toJson(),
        "dates": dates.toJson(),
    };
}

class Dates {
    dynamic startDate;
    dynamic endDate;
    dynamic remainingDays;

    Dates({
        required this.startDate,
        required this.endDate,
        required this.remainingDays,
    });

    factory Dates.fromRawJson(String str) => Dates.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Dates.fromJson(Map<String, dynamic> json) => Dates(
        startDate: json["start_date"],
        endDate: json["end_date"],
        remainingDays: json["remaining_days"],
    );

    Map<String, dynamic> toJson() => {
        "start_date": startDate,
        "end_date": endDate,
        "remaining_days": remainingDays,
    };
}

class PaymentDetails {
    String method;
    dynamic inputs;
    VerificationStatus verificationStatus;

    PaymentDetails({
        required this.method,
        required this.inputs,
        required this.verificationStatus,
    });

    factory PaymentDetails.fromRawJson(String str) =>
        PaymentDetails.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PaymentDetails.fromJson(Map<String, dynamic> json) => PaymentDetails(
        method: json["method"] ?? "",
        inputs: json["inputs"] ?? {},
        verificationStatus: verificationStatusValues.map[json["verification_status"]] ??
            VerificationStatus.UNVERIFIED_PHONE,
    );

    Map<String, dynamic> toJson() => {
        "method": method,
        "inputs": inputs,
        "verification_status":
        verificationStatusValues.reverse[verificationStatus],
    };
}

class InputsClass {
    Name? name;
    Name? phone;
    ImageModel? image;
    Name? text;
    ImageModel? photo;

    InputsClass({
        this.name,
        this.phone,
        this.image,
        this.text,
        this.photo,
    });

    factory InputsClass.fromRawJson(String str) =>
        InputsClass.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory InputsClass.fromJson(Map<String, dynamic> json) => InputsClass(
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        phone: json["phone"] == null ? null : Name.fromJson(json["phone"]),
        image: json["image"] == null ? null : ImageModel.fromJson(json["image"]),
        text: json["text"] == null ? null : Name.fromJson(json["text"]),
        photo: json["photo"] == null ? null : ImageModel.fromJson(json["photo"]),
    );

    Map<String, dynamic> toJson() => {
        "name": name?.toJson(),
        "phone": phone?.toJson(),
        "image": image?.toJson(),
        "text": text?.toJson(),
        "photo": photo?.toJson(),
    };
}

class ImageModel {
    Value value;
    ImageType type;
    bool required;

    ImageModel({
        required this.value,
        required this.type,
        required this.required,
    });

    factory ImageModel.fromRawJson(String str) =>
        ImageModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
        value: Value.fromJson(json["value"]),
        type: imageTypeValues.map[json["type"]] ?? ImageType.IMAGE,
        required: json["required"] ?? false,
    );

    Map<String, dynamic> toJson() => {
        "value": value.toJson(),
        "type": imageTypeValues.reverse[type],
        "required": required,
    };
}

enum ImageType { IMAGE }

final imageTypeValues = EnumValues({"image": ImageType.IMAGE});

class Value {
    String url;
    ImageType type;

    Value({
        required this.url,
        required this.type,
    });

    factory Value.fromRawJson(String str) => Value.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Value.fromJson(Map<String, dynamic> json) => Value(
        url: json["url"] ?? "",
        type: imageTypeValues.map[json["type"]] ?? ImageType.IMAGE,
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "type": imageTypeValues.reverse[type],
    };
}

class Name {
    String value;
    NameType type;
    bool required;

    Name({
        required this.value,
        required this.type,
        required this.required,
    });

    factory Name.fromRawJson(String str) => Name.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Name.fromJson(Map<String, dynamic> json) => Name(
        value: json["value"] ?? "",
        type: nameTypeValues.map[json["type"]] ?? NameType.TEXT,
        required: json["required"] ?? false,
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "type": nameTypeValues.reverse[type],
        "required": required,
    };
}

enum NameType { PHONE, TEXT }

final nameTypeValues =
EnumValues({"phone": NameType.PHONE, "text": NameType.TEXT});

enum VerificationStatus { UNVERIFIED_PHONE, VERIFIED }

final verificationStatusValues = EnumValues({
    "unverified: رقم الهاتف غير صالح في حقل phone":
    VerificationStatus.UNVERIFIED_PHONE,
    "verified": VerificationStatus.VERIFIED
});

enum Status { PENDING }

final statusValues = EnumValues({"pending": Status.PENDING});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
        reverseMap = map.map((k, v) => MapEntry(v, k));
        return reverseMap;
    }
}
