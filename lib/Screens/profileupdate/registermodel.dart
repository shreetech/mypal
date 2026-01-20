// ignore_for_file: non_constant_identifier_names

class RegisterModel {
  final String ip_address;
  final String username;
  final String gender;
  final String mypic;
  final String fcmtoken;
  final String country;
  RegisterModel(
      {required this.ip_address,
      required this.fcmtoken,
      required this.country,
      required this.username,
      required this.gender,
      required this.mypic});
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'ip_address': ip_address,
      'username': username,
      'gender': gender,
      'mypic': mypic,
      'country': country,
      'fcm_key': fcmtoken
    };
  }
}
