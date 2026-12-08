import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
import "package:gharsa/features/root/cubit/root_state.dart";

void main() {
  test("initial state is RootTabChanged(0)", () {
    final cubit = RootCubit();
    expect(
      cubit.state,
      isA<RootTabChanged>().having((s) => s.currentIndex, "currentIndex", 0),
    );
    cubit.close();
  });

  blocTest<RootCubit, RootState>(
    "emits RootTabChanged with selected index when changeTab is called",
    build: RootCubit.new,
    act: (cubit) => cubit.changeTab(2),
    expect: () => [
      isA<RootTabChanged>().having((s) => s.currentIndex, "currentIndex", 2),
    ],
  );

  blocTest<RootCubit, RootState>(
    "ignores out-of-range tab index",
    build: RootCubit.new,
    act: (cubit) => cubit.changeTab(5),
    expect: () => const <RootState>[],
  );
}
