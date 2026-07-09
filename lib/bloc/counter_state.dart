/// Immutable snapshot of the counter feature.
///
/// Every emitted state represents the complete data needed by the UI at that
/// moment. For this app, that data is only the current counter value.
class CounterState {
  final int counter;

  CounterState({required this.counter});
}
