// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  bool? success;
  Data? data;

  UserModel({
    this.success,
    this.data,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? ipAddress;
  String? username;
  String? gender;
  String? profile;
  String? country;
  String? activeStatus;
  String? activeId;
  String? searchingStatus;
  String? fcmKey;
  String? allowFriendsSearch;
  String? allowAutoAccept;
  String? status;
  String? lastSeen;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.ipAddress,
    this.username,
    this.gender,
    this.profile,
    this.country,
    this.activeStatus,
    this.activeId,
    this.searchingStatus,
    this.fcmKey,
    this.allowFriendsSearch,
    this.allowAutoAccept,
    this.status,
    this.lastSeen,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        ipAddress: json["ip_address"],
        username: json["username"],
        gender: json["gender"],
        profile: json["profile"],
        country: json["country"],
        activeStatus: json["active_status"],
        activeId: json["active_id"],
        searchingStatus: json["searching_status"],
        fcmKey: json["fcm_key"],
        allowFriendsSearch: json["allow_friends_search"],
        allowAutoAccept: json["allow_auto_accept"],
        status: json["status"],
        lastSeen: json["last_seen"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ip_address": ipAddress,
        "username": username,
        "gender": gender,
        "profile": profile,
        "country": country,
        "active_status": activeStatus,
        "active_id": activeId,
        "searching_status": searchingStatus,
        "fcm_key": fcmKey,
        "allow_friends_search": allowFriendsSearch,
        "allow_auto_accept": allowAutoAccept,
        "status": status,
        "last_seen": lastSeen,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
