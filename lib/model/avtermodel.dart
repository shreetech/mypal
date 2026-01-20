// To parse this JSON data, do
//
//     final avatarModel = avatarModelFromJson(jsonString);

import 'dart:convert';

AvatarModel avatarModelFromJson(String str) =>
    AvatarModel.fromJson(json.decode(str));

String avatarModelToJson(AvatarModel data) => json.encode(data.toJson());

class AvatarModel {
  bool? success;
  List<Avatardata>? data;

  AvatarModel({
    this.success,
    this.data,
  });

  factory AvatarModel.fromJson(Map<String, dynamic> json) => AvatarModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Avatardata>.from(
                json["data"]!.map((x) => Avatardata.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Avatardata {
  int? id;
  String? images;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Avatardata({
    this.id,
    this.images,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Avatardata.fromJson(Map<String, dynamic> json) => Avatardata(
        id: json["id"],
        images: json["images"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "images": images,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
