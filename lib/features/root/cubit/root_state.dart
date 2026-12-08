sealed class RootState {
  const RootState();
}

class RootTabChanged extends RootState {
  const RootTabChanged(this.currentIndex);
  final int currentIndex;
}
