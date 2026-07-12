/// Base type for all counter actions.
///
/// A sealed event hierarchy lets the bloc know the complete set of actions this
/// feature can handle: incrementing and decrementing the counter.
sealed class CounterEvent {}

/// User intent to increase the counter value by one.
class IncrementEvent extends CounterEvent {}

/// User intent to decrease the counter value by one.
///
/// This event carries no BuildContext. The bloc only decides the next
/// CounterState, and the page listens to that state for UI feedback such as
/// SnackBars.
class DecrementEvent extends CounterEvent {
  DecrementEvent();
}
