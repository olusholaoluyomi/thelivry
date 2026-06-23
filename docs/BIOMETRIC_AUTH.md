# Biometric Authentication Implementation

This document describes the biometric authentication (Face ID/Touch ID/Fingerprint) feature implementation.

## Overview

The app now supports optional biometric login using the `local_auth` package. Users can opt-in to biometric authentication after a successful email/password login, enabling quick login on subsequent visits.

## Files Modified/Added

### New Files
- `lib/services/biometric_auth_service.dart` - Service for biometric authentication
- `test/services/biometric_auth_service_test.dart` - Unit tests for the service

### Modified Files
- `pubspec.yaml` - Added `local_auth: ^2.1.7` dependency
- `android/app/src/main/AndroidManifest.xml` - Added biometric permissions
- `ios/Runner/Info.plist` - Added Face ID usage description
- `lib/screens/auth/login.dart` - Integrated biometric authentication

## User Flow

### First-Time Login
1. User logs in with email and password
2. After successful login, a dialog prompts to enable biometric login
3. If user accepts:
   - Biometric authentication is triggered for confirmation
   - Credentials are stored in SharedPreferences
   - Opt-in flag is set
4. User proceeds to home screen

### Returning User with Biometrics Enabled
1. Login screen checks for biometric availability and opt-in status
2. If enabled, a "Login with Face ID/Fingerprint" button appears
3. User taps the button
4. Biometric authentication is triggered
5. On success, stored credentials are used to perform login
6. User proceeds to home screen

### Traditional Login Still Available
- Users can still use email/password login at any time
- Biometric login is optional and can be declined

## BiometricAuthService API

### Methods

#### `isBiometricAvailable()`
Checks if the device supports biometric authentication.

#### `getAvailableBiometrics()`
Returns list of available biometric types (face, fingerprint, iris).

#### `authenticate({String reason})`
Triggers biometric authentication with a custom reason message.

#### `isBiometricLoginEnabled()`
Checks if user has opted-in to biometric login.

#### `enableBiometricLogin(String email, String password)`
Enables biometric login and stores credentials in SharedPreferences.

#### `disableBiometricLogin()`
Disables biometric login and removes stored credentials.

#### `getStoredCredentials()`
Retrieves stored email and password for biometric login.

#### `getBiometricTypeLabel(List<BiometricType> types)`
Returns user-friendly label (Face ID, Fingerprint, etc).

## Platform Configuration

### Android
Permissions added to `AndroidManifest.xml`:
- `android.permission.USE_BIOMETRIC`
- `android.permission.USE_FINGERPRINT`

### iOS
Added to `Info.plist`:
- `NSFaceIDUsageDescription` - Explains why Face ID is used

## Security Considerations

⚠️ **Important Security Note**

This implementation uses `SharedPreferences` to store credentials, which is **not encrypted at rest** on Android. This was done per the requirements, but has important security implications:

### Current Implementation
- Email and password stored in plain text in SharedPreferences
- Biometric authentication gates access to these credentials
- Suitable for development/testing

### Production Recommendations
1. **Use flutter_secure_storage**: Provides encrypted storage on both platforms
2. **Use refresh tokens**: Store a refresh token instead of password
3. **Implement token rotation**: Regularly rotate authentication tokens
4. **Add server-side validation**: Verify biometric login attempts server-side
5. **Add device binding**: Bind credentials to specific device identifiers

## Testing

Unit tests cover:
- Enabling/disabling biometric login
- Credential storage and retrieval
- Opt-in state management

Run tests:
```bash
flutter test test/services/biometric_auth_service_test.dart
```

## Future Enhancements

### Profile Settings Integration
Add option in Profile > Security to:
- Enable/disable biometric login
- View current biometric status
- Clear stored credentials

### Additional Security Features
- Add session timeout for biometric logins
- Implement biometric re-authentication for sensitive actions
- Add option to require biometric + PIN for extra security
- Track failed biometric attempts

## Troubleshooting

### Biometric button not appearing
- Check device has biometric hardware
- Verify biometric is enrolled in device settings
- Confirm app has necessary permissions

### Authentication fails
- Check biometric is properly enrolled
- Try re-enabling biometric login
- Clear app data and login again

## Dependencies

- `local_auth: ^2.1.7` - Biometric authentication
- `shared_preferences: ^2.5.3` - Credential storage
