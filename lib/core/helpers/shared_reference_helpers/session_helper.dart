import "dart:async";

import "package:flutter/foundation.dart";
import "package:gharsa/core/helpers/constants/storage_keys.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/secure_storage_helper.dart";
import "package:gharsa/core/helpers/shared_reference_helpers/shared_pref_helper.dart";

class SessionHelper {
  SessionHelper._();

  static String? _inMemoryToken;
  static String? _inMemoryUserName;
  static String? _inMemoryUserEmail;

  static final ValueNotifier<String> profileImageNotifier =
      ValueNotifier<String>("");

  static void initProfileImage() {
    profileImageNotifier.value = SharedPrefHelper.getString(
      StorageKeys.profileImagePath,
    );
  }

  static Future<void> saveProfileImage(String path) async {
    await SharedPrefHelper.setData(StorageKeys.profileImagePath, path);
    profileImageNotifier.value = path;
  }

  static final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  static Stream<void> get sessionExpired => _sessionExpiredController.stream;

  static void notifySessionExpired() {
    _sessionExpiredController.add(null);
  }

  static bool get rememberMe {
    return SharedPrefHelper.getBool(StorageKeys.rememberMe);
  }

  static String get displayName {
    if (_inMemoryUserName != null && _inMemoryUserName!.trim().isNotEmpty) {
      return _inMemoryUserName!;
    }
    return SharedPrefHelper.getString(StorageKeys.userName);
  }

  static String get email {
    if (_inMemoryUserEmail != null && _inMemoryUserEmail!.trim().isNotEmpty) {
      return _inMemoryUserEmail!;
    }
    return SharedPrefHelper.getString(StorageKeys.userEmail);
  }

  static Future<String> getToken() async {
    if (_inMemoryToken != null && _inMemoryToken!.trim().isNotEmpty) {
      return _inMemoryToken!;
    }
    if (!rememberMe) return "";
    return SecureStorageHelper.getString(StorageKeys.userToken);
  }

  static Future<bool> get isLoggedIn async {
    if (_inMemoryToken != null && _inMemoryToken!.trim().isNotEmpty) {
      return true;
    }
    if (!rememberMe) return false;
    final token = await SecureStorageHelper.getString(StorageKeys.userToken);
    return token.trim().isNotEmpty;
  }

  static bool get hasSeenOnboarding {
    return SharedPrefHelper.getBool(StorageKeys.hasSeenOnboarding);
  }

  static Future<void> setHasSeenOnboarding() async {
    await SharedPrefHelper.setData(StorageKeys.hasSeenOnboarding, true);
  }

  static Future<void> saveSession({
    required String token,
    String? displayName,
    String? email,
    bool rememberMe = true,
  }) async {
    _inMemoryToken = token;
    _inMemoryUserName = displayName;
    _inMemoryUserEmail = email;
    await SharedPrefHelper.setData(StorageKeys.rememberMe, rememberMe);
    if (rememberMe) {
      await SecureStorageHelper.setString(StorageKeys.userToken, token);
    } else {
      await SecureStorageHelper.removeData(StorageKeys.userToken);
    }
  }

  static Future<void> clearSession() async {
    _inMemoryToken = null;
    _inMemoryUserName = null;
    _inMemoryUserEmail = null;
    profileImageNotifier.value = "";
    await SharedPrefHelper.removeData(StorageKeys.rememberMe);
    await SharedPrefHelper.removeData(StorageKeys.userEmail);
    await SharedPrefHelper.removeData(StorageKeys.userName);
    await SharedPrefHelper.removeData(StorageKeys.profileImagePath);
    await SecureStorageHelper.clearAll();
  }
}
