import 'package:equatable/equatable.dart';

/// Base class for theme events
abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

/// Event to toggle dark mode
class ToggleDarkModeEvent extends ThemeEvent {
  const ToggleDarkModeEvent();
}

/// Event to set dark mode explicitly
class SetDarkModeEvent extends ThemeEvent {
  final bool isDarkMode;

  const SetDarkModeEvent(this.isDarkMode);

  @override
  List<Object?> get props => [isDarkMode];
}
