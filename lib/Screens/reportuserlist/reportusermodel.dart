// To parse this JSON data, do
//
//     final reportuserModel = reportuserModelFromJson(jsonString);

import 'dart:convert';

ReportuserModel reportuserModelFromJson(String str) =>
    ReportuserModel.fromJson(json.decode(str));

String reportuserModelToJson(ReportuserModel data) =>
    json.encode(data.toJson());

class ReportuserModel {
  bool? success;
  List<ReportList>? data;

  ReportuserModel({
    this.success,
    this.data,
  });

  factory ReportuserModel.fromJson(Map<String, dynamic> json) =>
      ReportuserModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<ReportList>.from(
                json["data"]!.map((x) => ReportList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ReportList {
  int? id;
  String? uId;
  String? fId;
  String? report;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  ReportList({
    this.id,
    this.uId,
    this.fId,
    this.report,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ReportList.fromJson(Map<String, dynamic> json) => ReportList(
        id: json["id"],
        uId: json["u_id"],
        fId: json["f_id"],
        report: json["report"],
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
        "report": report,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
