import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/theme/theme_event.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';

/// Bloc for managing app theme (light/dark mode)
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState(isDarkMode: false)) {
    // Register event handlers
    on<ToggleDarkModeEvent>(_onToggleDarkMode);
    on<SetDarkModeEvent>(_onSetDarkMode);
  }

  /// Toggle dark mode on/off
  Future<void> _onToggleDarkMode(
      ToggleDarkModeEvent event, Emitter<ThemeState> emit) async {
    emit(state.copyWith(isDarkMode: !state.isDarkMode));
  }

  /// Set dark mode explicitly
  Future<void> _onSetDarkMode(
      SetDarkModeEvent event, Emitter<ThemeState> emit) async {
    emit(state.copyWith(isDarkMode: event.isDarkMode));
  }
}
