// To parse this JSON data, do
//
//     final planModel = planModelFromJson(jsonString);

import 'dart:convert';

PlanModel planModelFromJson(String str) => PlanModel.fromJson(json.decode(str));

String planModelToJson(PlanModel data) => json.encode(data.toJson());

class PlanModel {
  bool? success;
  List<PlanList>? data;

  PlanModel({
    this.success,
    this.data,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) => PlanModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<PlanList>.from(
                json["data"]!.map((x) => PlanList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PlanList {
  int? id;
  String? planName;
  String? validity;
  String? description;
  int? amount;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  PlanList({
    this.id,
    this.planName,
    this.validity,
    this.description,
    this.amount,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PlanList.fromJson(Map<String, dynamic> json) => PlanList(
        id: json["id"],
        planName: json["plan_name"],
        validity: json["validity"],
        description: json["description"],
        amount: json["amount"],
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
        "plan_name": planName,
        "validity": validity,
        "description": description,
        "amount": amount,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
