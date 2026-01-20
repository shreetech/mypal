// To parse this JSON data, do
//
//     final matchingModel = matchingModelFromJson(jsonString);

import 'dart:convert';

MatchingModel matchingModelFromJson(String str) =>
    MatchingModel.fromJson(json.decode(str));

String matchingModelToJson(MatchingModel data) => json.encode(data.toJson());

class MatchingModel {
  bool? success;
  List<Matchingdata>? data;

  MatchingModel({
    this.success,
    this.data,
  });

  factory MatchingModel.fromJson(Map<String, dynamic> json) => MatchingModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Matchingdata>.from(
                json["data"]!.map((x) => Matchingdata.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Matchingdata {
  int? id;
  String? ipAddress;
  String? username;
  String? gender;
  String? profile;
  String? country;
  String? activeStatus;
  String? searchingStatus;
  String? status;
  String? lastSeen;
  DateTime? createdAt;
  DateTime? updatedAt;

  Matchingdata({
    this.id,
    this.ipAddress,
    this.username,
    this.gender,
    this.profile,
    this.country,
    this.activeStatus,
    this.searchingStatus,
    this.status,
    this.lastSeen,
    this.createdAt,
    this.updatedAt,
  });

  factory Matchingdata.fromJson(Map<String, dynamic> json) => Matchingdata(
        id: json["id"],
        ipAddress: json["ip_address"],
        username: json["username"],
        gender: json["gender"],
        profile: json["profile"],
        country: json["country"],
        activeStatus: json["active_status"],
        searchingStatus: json["searching_status"],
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
        "searching_status": searchingStatus,
        "status": status,
        "last_seen": lastSeen,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
