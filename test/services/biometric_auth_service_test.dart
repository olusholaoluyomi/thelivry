import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/services/biometric_auth_service.dart';

void main() {
  group('BiometricAuthService', () {
    late BiometricAuthService service;

    setUp(() {
      service = BiometricAuthService();
      SharedPreferences.setMockInitialValues({});
    });

    test('isBiometricLoginEnabled returns false when not enabled', () async {
      final result = await service.isBiometricLoginEnabled();
      expect(result, false);
    });

    test('enableBiometricLogin stores credentials', () async {
      await service.enableBiometricLogin('test@example.com', 'password123');
      
      final enabled = await service.isBiometricLoginEnabled();
      expect(enabled, true);
      
      final credentials = await service.getStoredCredentials();
      expect(credentials, isNotNull);
      expect(credentials!['email'], 'test@example.com');
      expect(credentials['password'], 'password123');
    });

    test('disableBiometricLogin removes credentials', () async {
      await service.enableBiometricLogin('test@example.com', 'password123');
      await service.disableBiometricLogin();
      
      final enabled = await service.isBiometricLoginEnabled();
      expect(enabled, false);
      
      final credentials = await service.getStoredCredentials();
      expect(credentials, isNull);
    });

    test('getStoredCredentials returns null when no credentials stored', () async {
      final credentials = await service.getStoredCredentials();
      expect(credentials, isNull);
    });

    test('getBiometricTypeLabel returns correct labels', () {
      expect(service.getBiometricTypeLabel([]), 'Biometric');
    });
  });
}
