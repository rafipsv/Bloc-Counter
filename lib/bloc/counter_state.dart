/// Immutable snapshot of the counter feature.
///
/// Every emitted state represents the complete data needed by the UI at that
/// moment. [counter] is the value to render, and [message] is an optional
/// one-time UI message that the page can show from a Bloc listener.
class CounterState {
  /// Current counter value shown on the page.
  final int counter;

  /// Optional feedback for UI-only side effects, such as a SnackBar.
  final String? message;

  CounterState({required this.counter, this.message});
}
