import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskmanagement/core/theme/theme_event.dart';
import 'package:taskmanagement/core/theme/theme_state.dart';

/// Bloc for managing app theme (light/dark mode)
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeBoxName = 'themeBox';
  static const String _isDarkModeKey = 'isDarkMode';

  ThemeBloc() : super(const ThemeState(isDarkMode: false)) {
    // Register event handlers
    on<ToggleDarkModeEvent>(_onToggleDarkMode);
    on<SetDarkModeEvent>(_onSetDarkMode);

    // Load saved theme preference
    _loadThemePreference();
  }

  /// Load theme preference from Hive
  Future<void> _loadThemePreference() async {
    try {
      final box = await Hive.openBox(_themeBoxName);
      final isDarkMode = box.get(_isDarkModeKey, defaultValue: false) as bool;
      emit(ThemeState(isDarkMode: isDarkMode));
    } catch (e) {
      // If error loading, default to light mode
      emit(const ThemeState(isDarkMode: false));
    }
  }

  /// Toggle dark mode on/off
  Future<void> _onToggleDarkMode(
      ToggleDarkModeEvent event, Emitter<ThemeState> emit) async {
    final newIsDarkMode = !state.isDarkMode;
    await _saveThemePreference(newIsDarkMode);
    emit(state.copyWith(isDarkMode: newIsDarkMode));
  }

  /// Set dark mode explicitly
  Future<void> _onSetDarkMode(
      SetDarkModeEvent event, Emitter<ThemeState> emit) async {
    await _saveThemePreference(event.isDarkMode);
    emit(state.copyWith(isDarkMode: event.isDarkMode));
  }

  /// Save theme preference to Hive
  Future<void> _saveThemePreference(bool isDarkMode) async {
    try {
      final box = await Hive.openBox(_themeBoxName);
      await box.put(_isDarkModeKey, isDarkMode);
    } catch (e) {
      // Silently fail - preferences won't persist but app will still work
    }
  }
}
