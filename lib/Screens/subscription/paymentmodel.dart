// ignore_for_file: non_constant_identifier_names

class PaymentModel {
  final String u_id;
  final String pid;
  final String transection_id;
  final String amount;
  final String status;

  PaymentModel({
    required this.u_id,
    required this.pid,
    required this.transection_id,
    required this.amount,
    required this.status,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'u_id': u_id,
      'pid': pid,
      'transection_id': transection_id,
      'amount': amount,
      'status': status
    };
  }
}
