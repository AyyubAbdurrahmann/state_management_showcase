class AppState {
  final int counter;
  
  const AppState({required this.counter});
  
  factory AppState.initial() => const AppState(counter: 0);
}
