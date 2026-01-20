// To parse this JSON data, do
//
//     final lastMsgModel = lastMsgModelFromJson(jsonString);

import 'dart:convert';

LastMsgModel lastMsgModelFromJson(String str) =>
    LastMsgModel.fromJson(json.decode(str));

String lastMsgModelToJson(LastMsgModel data) => json.encode(data.toJson());

class LastMsgModel {
  bool? success;
  Lastmes? data;

  LastMsgModel({
    this.success,
    this.data,
  });

  factory LastMsgModel.fromJson(Map<String, dynamic> json) => LastMsgModel(
        success: json["success"],
        data: json["data"] == null ? null : Lastmes.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
      };
}

class Lastmes {
  int? id;
  String? senderId;
  String? receiverId;
  String? message;
  String? sentAt;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Lastmes({
    this.id,
    this.senderId,
    this.receiverId,
    this.message,
    this.sentAt,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Lastmes.fromJson(Map<String, dynamic> json) => Lastmes(
        id: json["id"],
        senderId: json["sender_id"],
        receiverId: json["receiver_id"],
        message: json["message"],
        sentAt: json["sentAt"],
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
        "sender_id": senderId,
        "receiver_id": receiverId,
        "message": message,
        "sentAt": sentAt,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
