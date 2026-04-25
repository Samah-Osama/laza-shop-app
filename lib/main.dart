import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:laza_shop_app/blocs/cart/cart_cubit.dart';
import 'package:laza_shop_app/blocs/local_cubit.dart';
import 'package:laza_shop_app/blocs/products/product_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_state.dart';
import 'package:laza_shop_app/core/app_theme.dart';
import 'package:laza_shop_app/l10n/app_localizations.dart';
import 'package:laza_shop_app/screens/sign_up_screen.dart';
import 'package:laza_shop_app/services/cache_helper.dart';
import 'package:laza_shop_app/services/products_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const LazaApp());
}


class LazaApp extends StatelessWidget {
  const LazaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(
          create: (_) => ProductCubit(productService: ProductService()),
        ),
      ],
      child: const AppView(),
    );
  }
}


class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        return BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) {
            return MaterialApp(
              title: 'Laza',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode:
                  themeState.isDark ? ThemeMode.dark : ThemeMode.light,
              locale: locale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [Locale('en'), Locale('ar')],
              home: const SignUpScreen(),
            );
          },
        );
      },
    );
  }
}


