# BLoC Counter

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-BLoC-6C63FF?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Learning%20Ready-16A34A?style=for-the-badge)

A clean Flutter counter app built with the BLoC pattern. The project is small on
purpose, but it is structured like a real feature module so it can be used as a
future reference for event-driven state management.

## Why This Project Matters

The default Flutter counter app keeps state inside a widget. This version moves
that state into a dedicated BLoC layer, making the UI easier to read, test, and
extend.

Use this project as a compact reference for:

- Creating events for user actions.
- Emitting immutable state objects from a bloc.
- Rebuilding Flutter UI with `BlocBuilder`.
- Keeping the app entry point, app shell, feature page, and business logic in
  separate files.
- Writing a basic widget test against the real app.

## Feature Overview

| Feature | Description |
| --- | --- |
| Increment | Adds `1` to the current counter value. |
| Decrement | Subtracts `1` only when the counter is above zero. |
| Guardrail | Prevents negative values and shows a SnackBar at zero. |
| BLoC State | Keeps counter changes outside the widget tree. |
| Widget Test | Verifies the initial value and increment interaction. |

## Architecture

```text
User taps button
      |
      v
CounterPage dispatches event
      |
      v
CounterBloc handles event
      |
      v
CounterState is emitted
      |
      v
BlocBuilder rebuilds counter text
```

## Project Structure

```text
lib/
  main.dart                 App entry point
  app.dart                  MaterialApp configuration
  bloc/
    counter_bloc.dart       Event handling and state emission
    counter_event.dart      User actions for the counter feature
    counter_state.dart      Immutable counter state snapshot
  pages/
    counter_page.dart       UI layer connected to CounterBloc

test/
  widget_test.dart          Smoke test for the counter interaction
```

## Core Files

### `lib/main.dart`

Starts the Flutter application with `MyApp`.

### `lib/app.dart`

Contains the root `MaterialApp`, app title, theme setup, and first screen.

### `lib/bloc/counter_event.dart`

Defines the actions the feature supports:

- `IncrementEvent`
- `DecrementEvent`

### `lib/bloc/counter_state.dart`

Holds the current counter value. Each state is a complete snapshot of what the
UI needs to render.

### `lib/bloc/counter_bloc.dart`

Receives counter events and emits the next state. It also protects the counter
from going below zero.

### `lib/pages/counter_page.dart`

Owns the bloc instance, dispatches button actions, and uses `BlocBuilder` to
render the latest counter value.

## Getting Started

Make sure Flutter is installed, then run:

```bash
flutter pub get
flutter run
```

Run tests:

```bash
flutter test
```

Run static analysis:

```bash
dart analyze
```

## Learning Notes

### Event

An event describes what happened:

```dart
counterBloc.add(IncrementEvent());
```

### Bloc

The bloc decides how the app should respond:

```dart
on<IncrementEvent>((event, emit) {
  emit(CounterState(counter: state.counter + 1));
});
```

### State

The state describes what the UI should show:

```dart
CounterState(counter: 1);
```

### UI

The UI listens and rebuilds only where the state is needed:

```dart
BlocBuilder<CounterBloc, CounterState>(
  bloc: counterBloc,
  builder: (context, state) {
    return Text(state.counter.toString());
  },
);
```

## Development Checklist

- Keep widgets focused on presentation.
- Keep business rules inside the bloc.
- Emit new state objects instead of mutating old ones.
- Close bloc instances that are created manually by a widget.
- Add tests whenever a new event or state rule is introduced.

## Suggested Next Improvements

- Add a reset button with `ResetEvent`.
- Move SnackBar feedback out of the bloc using `BlocListener`.
- Add `Equatable` for cleaner state comparison.
- Add bloc unit tests for increment, decrement, and zero-boundary behavior.
- Improve the UI with a custom counter card and animated value changes.

## Tech Stack

| Tool | Purpose |
| --- | --- |
| Flutter | Cross-platform UI framework |
| Dart | Programming language |
| flutter_bloc | BLoC integration for Flutter widgets |
| flutter_test | Widget testing framework |
| flutter_lints | Recommended Dart and Flutter lint rules |

## Author Notes

This app is intentionally simple, but the structure is the important part. Once
the flow of event to bloc to state to UI becomes natural, the same pattern can
scale to authentication, carts, forms, dashboards, and production-grade feature
modules.
