import 'dart:convert';

class ProductModel {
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

    ProductModel({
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

    factory ProductModel.fromRawJson(String str) => ProductModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        currency: json["currency"],
        status: json["status"],
        images: List<String>.from(json["images"].map((x) => x)),
        subscriptionPrice: json["subscription_price"],
        description: json["description"],
        city: json["city"],
        subCategoryId: json["sub_category_id"],
        subCategory: json["sub_category"],
        brand: json["brand"],
        offerId: json["offer_id"],
        ownerId: json["owner_id"],
        paymentDetails: PaymentDetails.fromJson(json["payment_details"]),
        dates: Dates.fromJson(json["dates"]),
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
    DateTime startDate;
    DateTime endDate;
    int remainingDays;

    Dates({
        required this.startDate,
        required this.endDate,
        required this.remainingDays,
    });

    factory Dates.fromRawJson(String str) => Dates.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Dates.fromJson(Map<String, dynamic> json) => Dates(
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        remainingDays: json["remaining_days"],
    );

    Map<String, dynamic> toJson() => {
        "start_date": "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
        "remaining_days": remainingDays,
    };
}

class PaymentDetails {
    String method;
    dynamic inputs;
    String verificationStatus;

    PaymentDetails({
        required this.method,
        required this.inputs,
        required this.verificationStatus,
    });

    factory PaymentDetails.fromRawJson(String str) => PaymentDetails.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PaymentDetails.fromJson(Map<String, dynamic> json) => PaymentDetails(
        method: json["method"],
        inputs: json["inputs"],
        verificationStatus: json["verification_status"],
    );

    Map<String, dynamic> toJson() => {
        "method": method,
        "inputs": inputs,
        "verification_status": verificationStatus,
    };
}

class InputsClass {
    Phone text;
    Phone phone;
    Photo photo;

    InputsClass({
        required this.text,
        required this.phone,
        required this.photo,
    });

    factory InputsClass.fromRawJson(String str) => InputsClass.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory InputsClass.fromJson(Map<String, dynamic> json) => InputsClass(
        text: Phone.fromJson(json["text"]),
        phone: Phone.fromJson(json["phone"]),
        photo: Photo.fromJson(json["photo"]),
    );

    Map<String, dynamic> toJson() => {
        "text": text.toJson(),
        "phone": phone.toJson(),
        "photo": photo.toJson(),
    };
}

class Phone {
    String value;
    String type;
    bool required;

    Phone({
        required this.value,
        required this.type,
        required this.required,
    });

    factory Phone.fromRawJson(String str) => Phone.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Phone.fromJson(Map<String, dynamic> json) => Phone(
        value: json["value"],
        type: json["type"],
        required: json["required"],
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "type": type,
        "required": required,
    };
}

class Photo {
    Value value;
    String type;
    bool required;

    Photo({
        required this.value,
        required this.type,
        required this.required,
    });

    factory Photo.fromRawJson(String str) => Photo.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Photo.fromJson(Map<String, dynamic> json) => Photo(
        value: Value.fromJson(json["value"]),
        type: json["type"],
        required: json["required"],
    );

    Map<String, dynamic> toJson() => {
        "value": value.toJson(),
        "type": type,
        "required": required,
    };
}

class Value {
    String url;
    String type;

    Value({
        required this.url,
        required this.type,
    });

    factory Value.fromRawJson(String str) => Value.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Value.fromJson(Map<String, dynamic> json) => Value(
        url: json["url"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "type": type,
    };
}
