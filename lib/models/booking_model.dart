
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String bookingId;
  final String userId;
  final String serviceId;
  final String serviceName;
  final Timestamp preferredDate;
  final String preferredTime;
  final String address;
  final String phoneNumber;
  final String status;
  final double totalPrice;
  final Timestamp createdAt;
  final Timestamp updatedAt;

  BookingModel({
    required this.bookingId,
    required this.userId,
    required this.serviceId,
    required this.serviceName,
    required this.preferredDate,
    required this.preferredTime,
    required this.address,
    required this.phoneNumber,
    required this.status,
    required this.totalPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      bookingId: json['bookingId'] as String,
      userId: json['userId'] as String,
      serviceId: json['serviceId'] as String,
      serviceName: json['serviceName'] as String,
      preferredDate: json['preferredDate'] as Timestamp,
      preferredTime: json['preferredTime'] as String,
      address: json['address'] as String,
      phoneNumber: json['phoneNumber'] as String,
      status: json['status'] as String,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      createdAt: json['createdAt'] as Timestamp,
      updatedAt: json['updatedAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'userId': userId,
      'serviceId': serviceId,
      'serviceName': serviceName,
      'preferredDate': preferredDate,
      'preferredTime': preferredTime,
      'address': address,
      'phoneNumber': phoneNumber,
      'status': status,
      'totalPrice': totalPrice,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
