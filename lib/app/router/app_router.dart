import 'package:first_app/app/router/routes.dart';
import 'package:first_app/features/address/presentation/screens/address_info.dart';
import 'package:first_app/features/address/presentation/screens/address_screen.dart';
import 'package:first_app/features/employee/presentation/screens/employee_screen.dart';
import 'package:first_app/features/home/home_screen.dart';
import 'package:first_app/features/orders/presentation/screens/orders_screen.dart';
import 'package:first_app/features/payment/presentation/payment_screen.dart';
import 'package:first_app/features/profile/presentation/screens/personal_data_screen.dart';
import 'package:first_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:first_app/features/settings/presentation/screens/privacy_policy_screen.dart';
import 'package:first_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:first_app/features/splash/splash_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(
      path: Routes.splash,
      builder: ((context, state) => const SplashScreen()),
    ),
    GoRoute(
      path: Routes.home,
      builder: ((context, state) => const HomeScreen()),
    ),
    GoRoute(
      path: Routes.profile,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const ProfileScreen()),
    ),
    GoRoute(
      path: Routes.personalData,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const PersonalDataScreen()),
    ),
    GoRoute(
      path: Routes.orders,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const OrdersScreen()),
    ),
    GoRoute(
      path: Routes.settings,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const SettingsScreen()),
    ),
    GoRoute(
      path: Routes.address,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const AddressScreen()),
    ),
    GoRoute(
      path: Routes.employee,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const EmployeeScreen()),
    ),
    GoRoute(
      path: Routes.addressInfo,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: AddressInfo(title: state.extra as String? ?? 'Адрес'),
      ),
    ),
    GoRoute(
      path: Routes.privacyPolicy,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const PrivacyPolicyScreen()),
    ),
    GoRoute(
      path: Routes.paymentMethod,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const PaymentScreen()),
    ),
  ],
);
