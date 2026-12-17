import "package:equatable/equatable.dart";

sealed class ConnectivityState extends Equatable {
  const ConnectivityState({this.isChecking = false});

  final bool isChecking;

  @override
  List<Object?> get props => [isChecking];
}

final class ConnectivityOnline extends ConnectivityState {
  const ConnectivityOnline({super.isChecking});
}

final class ConnectivityOffline extends ConnectivityState {
  const ConnectivityOffline({super.isChecking});
}
