import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds the app's [ThemeMode]. Starts with the phone's setting.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system);

  /// [current] is the brightness the user is looking at right now, so the
  /// toggle works even while the mode is still "system".
  void toggle(Brightness current) {
    emit(current == Brightness.dark ? ThemeMode.light : ThemeMode.dark);
  }
}