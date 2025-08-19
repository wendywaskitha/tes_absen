import 'package:local_auth/local_auth.dart';

class BiometricUtils {
  static final LocalAuthentication _localAuth = LocalAuthentication();

  /// Check if biometric authentication is available
  static Future<bool> isBiometricAvailable() async {
    try {
      return await _localAuth.canCheckBiometrics;
    } catch (e) {
      return false;
    }
  }

  /// Get available biometric types
  static Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  /// Authenticate with biometrics
  static Future<BiometricAuthResult> authenticate({
    String localizedReason = 'Please authenticate to continue',
    bool biometricOnly = false,
  }) async {
    try {
      final bool isAvailable = await isBiometricAvailable();
      
      if (!isAvailable) {
        return BiometricAuthResult(
          success: false,
          error: 'Biometric authentication not available',
        );
      }

      final bool didAuthenticate = await _localAuth.authenticate(
        localizedReason: localizedReason,
        options: AuthenticationOptions(
          biometricOnly: biometricOnly,
          stickyAuth: true,
        ),
      );

      if (didAuthenticate) {
        final availableBiometrics = await getAvailableBiometrics();
        String method = 'unknown';
        
        if (availableBiometrics.contains(BiometricType.fingerprint)) {
          method = 'fingerprint';
        } else if (availableBiometrics.contains(BiometricType.face)) {
          method = 'face_recognition';
        }

        return BiometricAuthResult(
          success: true,
          method: method,
          confidenceScore: 95.0, // Default confidence score
        );
      } else {
        return BiometricAuthResult(
          success: false,
          error: 'Authentication failed or cancelled',
        );
      }
    } catch (e) {
      return BiometricAuthResult(
        success: false,
        error: e.toString(),
      );
    }
  }
}

class BiometricAuthResult {
  final bool success;
  final String? method;
  final double? confidenceScore;
  final String? error;

  BiometricAuthResult({
    required this.success,
    this.method,
    this.confidenceScore,
    this.error,
  });
}
