import "dart:io";

import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl(this._connectionChecker);
  final InternetConnection _connectionChecker;

  @override
  Future<bool> get isConnected async {
    try {
      final hasAccess = await _connectionChecker.hasInternetAccess.timeout(
        const Duration(seconds: 5),
        onTimeout: () => false,
      );
      if (hasAccess) return true;
      final result = await InternetAddress.lookup(
        "google.com",
      ).timeout(const Duration(seconds: 4));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on Object {
      return false;
    }
  }
}
