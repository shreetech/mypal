// ignore_for_file: non_constant_identifier_names

class FcmupdateModel {
  final String ip_address;
  final String fcm_key;

  FcmupdateModel({
    required this.ip_address,
    required this.fcm_key,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'ip_address': ip_address,
      'fcm_key': fcm_key,
    };
  }
}
