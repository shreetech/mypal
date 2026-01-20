// To parse this JSON data, do
//
//     final blockeduserModel = blockeduserModelFromJson(jsonString);

import 'dart:convert';

BlockeduserModel blockeduserModelFromJson(String str) => BlockeduserModel.fromJson(json.decode(str));

String blockeduserModelToJson(BlockeduserModel data) => json.encode(data.toJson());

class BlockeduserModel {
    bool? success;
    List<BlockeduserList>? data;

    BlockeduserModel({
        this.success,
        this.data,
    });

    factory BlockeduserModel.fromJson(Map<String, dynamic> json) => BlockeduserModel(
        success: json["success"],
        data: json["data"] == null ? [] : List<BlockeduserList>.from(json["data"]!.map((x) => BlockeduserList.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class BlockeduserList {
    int? id;
    String? userId;
    String? blockedUserId;
    String? status;
    DateTime? createdAt;
    DateTime? updatedAt;

    BlockeduserList({
        this.id,
        this.userId,
        this.blockedUserId,
        this.status,
        this.createdAt,
        this.updatedAt,
    });

    factory BlockeduserList.fromJson(Map<String, dynamic> json) => BlockeduserList(
        id: json["id"],
        userId: json["user_id"],
        blockedUserId: json["blocked_user_id"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "blocked_user_id": blockedUserId,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
