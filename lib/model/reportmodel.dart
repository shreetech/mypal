// ignore_for_file: non_constant_identifier_names

class ReportModel {
  final String u_id;
  final String f_id;
  final String report;

  ReportModel({
    required this.u_id,
    required this.f_id,
    required this.report,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'u_id': u_id,
      'f_id': f_id,
      'report': report,
    };
  }
}
