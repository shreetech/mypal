// To parse this JSON data, do
//
//     final plandetailsModel = plandetailsModelFromJson(jsonString);

import 'dart:convert';

PlandetailsModel plandetailsModelFromJson(String str) =>
    PlandetailsModel.fromJson(json.decode(str));

String plandetailsModelToJson(PlandetailsModel data) =>
    json.encode(data.toJson());

class PlandetailsModel {
  bool? success;
  List<Plandetail>? data;

  PlandetailsModel({
    this.success,
    this.data,
  });

  factory PlandetailsModel.fromJson(Map<String, dynamic> json) =>
      PlandetailsModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Plandetail>.from(
                json["data"]!.map((x) => Plandetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Plandetail {
  int? amount;
  String? planName;
  int? remainingDays;
  String? subscribeDate;
  String? planExprireDate;

  Plandetail({
    this.amount,
    this.planName,
    this.remainingDays,
    this.subscribeDate,
    this.planExprireDate,
  });

  factory Plandetail.fromJson(Map<String, dynamic> json) => Plandetail(
        amount: json["amount"],
        planName: json["plan_name"],
        remainingDays: json["remaining_days"],
        subscribeDate: json["subscribe_date"],
        planExprireDate: json["plan_exprire_date"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "plan_name": planName,
        "remaining_days": remainingDays,
        "subscribe_date": subscribeDate,
        "plan_exprire_date": planExprireDate,
      };
}
