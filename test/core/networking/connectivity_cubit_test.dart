import "dart:async";

import "package:bloc_test/bloc_test.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/core/networking/connectivity/connectivity_cubit.dart";
import "package:gharsa/core/networking/connectivity/connectivity_state.dart";
import "package:gharsa/core/networking/remote/network_info.dart";
import "package:mocktail/mocktail.dart";

class MockNetworkInfo extends Mock implements NetworkInfo {}

class MockConnectivity extends Mock implements Connectivity {}

void main() {
  late MockNetworkInfo mockNetworkInfo;
  late MockConnectivity mockConnectivity;
  late StreamController<List<ConnectivityResult>> connectivityController;

  setUp(() {
    mockNetworkInfo = MockNetworkInfo();
    mockConnectivity = MockConnectivity();
    connectivityController =
        StreamController<List<ConnectivityResult>>.broadcast();
    when(
      () => mockConnectivity.onConnectivityChanged,
    ).thenAnswer((_) => connectivityController.stream);
  });

  tearDown(() async {
    await connectivityController.close();
  });

  blocTest<ConnectivityCubit, ConnectivityState>(
    "emits ConnectivityOffline when real internet check returns false",
    build: () {
      when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      return ConnectivityCubit(mockNetworkInfo, connectivity: mockConnectivity);
    },
    act: (cubit) => cubit.checkNow(),
    expect: () => const [ConnectivityOffline()],
  );

  blocTest<ConnectivityCubit, ConnectivityState>(
    "emits checking state then ConnectivityOnline when retry succeeds",
    build: () {
      when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      return ConnectivityCubit(mockNetworkInfo, connectivity: mockConnectivity);
    },
    seed: () => const ConnectivityOffline(),
    act: (cubit) => cubit.checkNow(),
    expect: () => const [
      ConnectivityOffline(isChecking: true),
      ConnectivityOnline(),
    ],
  );

  blocTest<ConnectivityCubit, ConnectivityState>(
    "emits ConnectivityOffline immediately when interface reports none",
    build: () {
      when(() => mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      return ConnectivityCubit(mockNetworkInfo, connectivity: mockConnectivity);
    },
    act: (cubit) async {
      cubit.startMonitoring();
      await Future<void>.delayed(Duration.zero);
      connectivityController.add(const [ConnectivityResult.none]);
    },
    expect: () => const [ConnectivityOnline(), ConnectivityOffline()],
  );
}
