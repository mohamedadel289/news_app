import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.dark);

  void changeTheme(ThemeMode themeMode) {
    if (state == themeMode) return;
    emit(themeMode);
  }
}
