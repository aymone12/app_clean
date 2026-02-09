
import 'package:flutter/material.dart';

import '../../models/booking_model.dart';
import '../../services/api_service.dart';

class BookingViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<BookingModel> _bookings = [];
  List<BookingModel> get bookings => _bookings;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchUserBookings(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _bookings = await _apiService.getUserBookings(userId);
    } catch (e) {
      // Handle error
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> createBooking(Map<String, dynamic> bookingData) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _apiService.createBooking(bookingData);
      // Optionally, refresh bookings
    } catch (e) {
      // Handle error
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }
}
