import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/features/root/cubit/root_state.dart";

class RootCubit extends Cubit<RootState> {
  RootCubit() : super(const RootTabChanged(0));

  void changeTab(int index) {
    if (index < 0 || index > 3) return;
    emit(RootTabChanged(index));
  }
}
