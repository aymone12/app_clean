
import 'package:flutter/material.dart';

import '../../models/service_model.dart';
import '../../services/api_service.dart';

class ServicesViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<ServiceModel> _services = [];
  List<ServiceModel> get services => _services;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchServices() async {
    _isLoading = true;
    notifyListeners();

    try {
      _services = await _apiService.getServices();
    } catch (e) {
      // Handle error
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }
}
