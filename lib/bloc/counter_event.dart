import 'package:flutter/material.dart';

/// Base type for all counter actions.
///
/// A sealed event hierarchy lets the bloc know the complete set of actions this
/// feature can handle: incrementing and decrementing the counter.
sealed class CounterEvent {}

/// User intent to increase the counter value by one.
class IncrementEvent extends CounterEvent {}

/// User intent to decrease the counter value by one.
///
/// The [context] is used by this learning app to show a SnackBar when the value
/// is already zero. In larger apps, UI feedback is usually emitted separately
/// from business state to keep the bloc independent from Flutter widgets.
class DecrementEvent extends CounterEvent {
  final BuildContext context;

  DecrementEvent({required this.context});
}
