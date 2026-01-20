// ignore_for_file: non_constant_identifier_names

class AutoupdatetModel {
  final String u_id;
  final String status;

  AutoupdatetModel({
    required this.u_id,
    required this.status,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'u_id': u_id,
      'status': status,
    };
  }
}
