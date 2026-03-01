import 'dart:convert';

class PossibleChatUserModel {
    int id;
    String name;

    PossibleChatUserModel({
        required this.id,
        required this.name,
    });

    factory PossibleChatUserModel.fromRawJson(String str) => PossibleChatUserModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PossibleChatUserModel.fromJson(Map<String, dynamic> json) => PossibleChatUserModel(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}
