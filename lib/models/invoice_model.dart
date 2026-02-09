
import 'package:cloud_firestore/cloud_firestore.dart';

class InvoiceModel {
  final String invoiceId;
  final String bookingId;
  final String userId;
  final String serviceName;
  final double totalAmount;
  final Timestamp issueDate;
  final String status;

  InvoiceModel({
    required this.invoiceId,
    required this.bookingId,
    required this.userId,
    required this.serviceName,
    required this.totalAmount,
    required this.issueDate,
    required this.status,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      invoiceId: json['invoiceId'] as String,
      bookingId: json['bookingId'] as String,
      userId: json['userId'] as String,
      serviceName: json['serviceName'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      issueDate: json['issueDate'] as Timestamp,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'invoiceId': invoiceId,
      'bookingId': bookingId,
      'userId': userId,
      'serviceName': serviceName,
      'totalAmount': totalAmount,
      'issueDate': issueDate,
      'status': status,
    };
  }
}
