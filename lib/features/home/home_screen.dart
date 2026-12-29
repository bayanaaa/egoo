import 'package:first_app/app/router/routes.dart';
import 'package:first_app/app/ui_kit/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: FilledButton(
          onPressed: () => context.push(Routes.profile),
          child: const Text('Профиль'),
        ),
      ),
    );
  }
}
