import 'package:bloc_counter/bloc/counter_event.dart';
import 'package:bloc_counter/bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Handles counter events and emits the next counter state.
///
/// The bloc starts at zero, increments by one, and never lets the counter move
/// below zero. When the user tries to decrement past zero, the bloc emits a
/// message in the state so the UI can decide how to present that feedback.
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(counter: 0)) {
    on<IncrementEvent>((event, emit) {
      // Emit a fresh state instead of mutating the current state.
      emit(CounterState(counter: state.counter + 1));
    });

    on<DecrementEvent>((event, emit) {
      if (state.counter > 0) {
        // Normal decrement: update the value and leave the optional message
        // empty.
        emit(CounterState(counter: state.counter - 1));
      } else {
        // Invalid decrement: keep the value at zero and let the UI show the
        // feedback from CounterState.message.
        emit(
          CounterState(counter: 0, message: 'Counter cannot go below zero!'),
        );
      }
    });
  }
}
