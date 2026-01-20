// To parse this JSON data, do
//
//     final reqModel = reqModelFromJson(jsonString);

import 'dart:convert';

ReqModel reqModelFromJson(String str) => ReqModel.fromJson(json.decode(str));

String reqModelToJson(ReqModel data) => json.encode(data.toJson());

class ReqModel {
  bool? success;
  List<Reqdata>? data;

  ReqModel({
    this.success,
    this.data,
  });

  factory ReqModel.fromJson(Map<String, dynamic> json) => ReqModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Reqdata>.from(json["data"]!.map((x) => Reqdata.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Reqdata {
  int? id;
  String? uId;
  String? fId;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Reqdata({
    this.id,
    this.uId,
    this.fId,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Reqdata.fromJson(Map<String, dynamic> json) => Reqdata(
        id: json["id"],
        uId: json["u_id"],
        fId: json["f_id"],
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
        "u_id": uId,
        "f_id": fId,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
