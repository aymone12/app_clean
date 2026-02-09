
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/user_model.dart';
import '../models/service_model.dart';
import '../models/booking_model.dart';
import '../models/invoice_model.dart';
import '../utils/constants.dart';

class ApiService {
  late final Dio _dio;
  final _storage = const FlutterSecureStorage();

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.read(key: 'auth_token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          // Handle token refresh logic here
        }
        return handler.next(e);
      },
    ));
  }

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );
      final token = response.data['token'];
      if (token != null) {
        await _storage.write(key: 'auth_token', value: token);
      }
      return UserModel.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<UserModel> register(Map<String, dynamic> userData) async {
    try {
      final response = await _dio.post(
        '/register',
        data: userData,
      );
      return UserModel.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<ServiceModel>> getServices() async {
    try {
      final response = await _dio.get('/services');
      return (response.data as List)
          .map((service) => ServiceModel.fromJson(service))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ServiceModel> getServiceById(String id) async {
    try {
      final response = await _dio.get('/services/$id');
      return ServiceModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<BookingModel> createBooking(Map<String, dynamic> bookingData) async {
    try {
      final response = await _dio.post('/bookings', data: bookingData);
      return BookingModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<BookingModel>> getUserBookings(String userId) async {
    try {
      final response = await _dio.get('/bookings', queryParameters: {'userId': userId});
      return (response.data as List)
          .map((booking) => BookingModel.fromJson(booking))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<BookingModel> updateBookingStatus(String bookingId, String status) async {
    try {
      final response = await _dio.put('/bookings/$bookingId', data: {'status': status});
      return BookingModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<InvoiceModel> getInvoice(String bookingId) async {
    try {
      final response = await _dio.get('/invoices', queryParameters: {'bookingId': bookingId});
      return InvoiceModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    String message = 'An unexpected error occurred';
    if (e.response != null) {
      message = e.response?.data['message'] ?? e.response?.statusMessage ?? message;
    } else {
      message = e.message ?? message;
    }
    return Exception(message);
  }
}
