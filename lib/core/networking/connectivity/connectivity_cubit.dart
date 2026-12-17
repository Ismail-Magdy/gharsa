import "dart:async";

import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/networking/connectivity/connectivity_state.dart";
import "package:gharsa/core/networking/remote/network_info.dart";

class ConnectivityCubit extends Cubit<ConnectivityState> {
  ConnectivityCubit(this._networkInfo, {Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity(),
      super(const ConnectivityOnline());

  static const Duration checkInterval = Duration(seconds: 15);

  final NetworkInfo _networkInfo;
  final Connectivity _connectivity;

  Timer? _periodicTimer;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _isCheckInFlight = false;

  void startMonitoring() {
    if (_periodicTimer != null) return;

    checkNow();
    _periodicTimer = Timer.periodic(checkInterval, (_) => checkNow());
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      results,
    ) {
      if (results.every((r) => r == .none)) {
        if (!isClosed) emit(const ConnectivityOffline());
        return;
      }
      checkNow();
    });
  }

  Future<void> checkNow() async {
    if (_isCheckInFlight || isClosed) return;
    _isCheckInFlight = true;

    if (state is ConnectivityOffline) {
      emit(const ConnectivityOffline(isChecking: true));
    }

    final hasInternet = await _networkInfo.isConnected;
    _isCheckInFlight = false;

    if (isClosed) return;
    emit(
      hasInternet ? const ConnectivityOnline() : const ConnectivityOffline(),
    );
  }

  @override
  Future<void> close() {
    _periodicTimer?.cancel();
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
