import 'package:first_app/app/router/app_router.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:first_app/features/sessions/session_cubit.dart';
import 'package:first_app/features/sessions/session_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SessionCubit(SessionStorage(prefs)),
      child: MaterialApp.router(
        title: 'Ego',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.background, fontFamily: "Nunito"),
        routerConfig: appRouter,
      ),
    );
  }
}
