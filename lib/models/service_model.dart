
import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceModel {
  final String serviceId;
  final String serviceName;
  final String description;
  final int durationHours;
  final double price;
  final String imageUrl;
  final bool activeStatus;
  final Timestamp createdAt;

  ServiceModel({
    required this.serviceId,
    required this.serviceName,
    required this.description,
    required this.durationHours,
    required this.price,
    required this.imageUrl,
    required this.activeStatus,
    required this.createdAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      serviceId: json['service_id']?.toString() ?? '',
      serviceName: json['service_name'] ?? '',
      description: json['description'] ?? '',
      durationHours: json['duration_hours'] as int? ?? 0,
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      imageUrl: json['image_url'] ?? '',
      activeStatus: json['active_status'] == 1 || json['active_status'] == true,
      createdAt: json['createdAt'] as Timestamp? ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'service_name': serviceName,
      'description': description,
      'duration_hours': durationHours,
      'price': price,
      'image_url': imageUrl,
      'active_status': activeStatus,
      'createdAt': createdAt,
    };
  }
}
