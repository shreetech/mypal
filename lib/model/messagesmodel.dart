// To parse this JSON data, do
//
//     final messageModel = messageModelFromJson(jsonString);

import 'dart:convert';

MessageModel messageModelFromJson(String str) =>
    MessageModel.fromJson(json.decode(str));

String messageModelToJson(MessageModel data) => json.encode(data.toJson());

class MessageModel {
  bool? success;
  List<Messagedata>? data;

  MessageModel({
    this.success,
    this.data,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Messagedata>.from(
                json["data"]!.map((x) => Messagedata.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Messagedata {
  int? id;
  String? senderId;
  String? receiverId;
  String? message;
  String? sentAt;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Messagedata({
    this.id,
    this.senderId,
    this.receiverId,
    this.message,
    this.sentAt,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Messagedata.fromJson(Map<String, dynamic> json) => Messagedata(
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
