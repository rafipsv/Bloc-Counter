import 'package:bloc_counter/bloc/counter_event.dart';
import 'package:bloc_counter/bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Handles counter events and emits the next counter state.
///
/// The bloc starts at zero, increments by one, and prevents the value from
/// moving below zero so the UI always receives a valid counter value.
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(counter: 0)) {
    on<IncrementEvent>((event, emit) {
      // Emit a new state instead of mutating the existing one.
      emit(CounterState(counter: state.counter + 1));
    });

    on<DecrementEvent>((event, emit) {
      if (state.counter > 0) {
        emit(CounterState(counter: state.counter - 1));
      } else {
        // Give immediate UI feedback while preserving the current valid state.
        ScaffoldMessenger.of(event.context).clearSnackBars();
        ScaffoldMessenger.of(event.context).showSnackBar(
          const SnackBar(
            content: Text('Counter cannot go below zero!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    });
  }
}
