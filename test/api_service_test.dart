
import 'package:flutter_test/flutter_test.dart';
import 'package:clean_serve/services/api_service.dart';

void main() {
  group('ApiService Tests', () {
    late ApiService apiService;

    setUp(() {
      apiService = ApiService();
    });

    test('ApiService should be initialized', () {
      expect(apiService, isNotNull);
    });

    // Add more tests for specific API methods here
    // For example, you can use a mocking library like 'mockito' 
    // to mock Dio responses and test the login/register/getServices logic.
  });
}
