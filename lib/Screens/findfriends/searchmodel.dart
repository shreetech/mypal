// To parse this JSON data, do
//
//     final searchModel = searchModelFromJson(jsonString);

import 'dart:convert';

SearchModel searchModelFromJson(String str) =>
    SearchModel.fromJson(json.decode(str));

String searchModelToJson(SearchModel data) => json.encode(data.toJson());

class SearchModel {
  bool? success;
  List<Searchdata>? data;

  SearchModel({
    this.success,
    this.data,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) => SearchModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Searchdata>.from(
                json["data"]!.map((x) => Searchdata.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Searchdata {
  int? id;
  String? ipAddress;
  String? username;
  String? gender;
  String? profile;
  String? country;
  String? activeStatus;
  String? searchingStatus;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Searchdata({
    this.id,
    this.ipAddress,
    this.username,
    this.gender,
    this.profile,
    this.country,
    this.activeStatus,
    this.searchingStatus,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Searchdata.fromJson(Map<String, dynamic> json) => Searchdata(
        id: json["id"],
        ipAddress: json["ip_address"],
        username: json["username"],
        gender: json["gender"],
        profile: json["profile"],
        country: json["country"],
        activeStatus: json["active_status"],
        searchingStatus: json["searching_status"],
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
        "ip_address": ipAddress,
        "username": username,
        "gender": gender,
        "profile": profile,
        "country": country,
        "active_status": activeStatus,
        "searching_status": searchingStatus,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
