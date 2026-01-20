// ignore_for_file: non_constant_identifier_names

class AvatarupdateModel {
  final String ip_address;
  final String mypic;

  AvatarupdateModel({
    required this.ip_address,
    required this.mypic,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'ip_address': ip_address,
      'mypic': mypic,
    };
  }
}
