import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/blocs/theme/theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(isDark: false));

  void toggleTheme() => emit(ThemeState(isDark: !state.isDark));
}