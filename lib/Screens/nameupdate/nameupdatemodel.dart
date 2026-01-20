// ignore_for_file: non_constant_identifier_names

class NameupdateModel {
  final String ip_address;
  final String username;

  NameupdateModel({
    required this.ip_address,
    required this.username,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'ip_address': ip_address,
      'username': username,
    };
  }
}
