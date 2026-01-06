import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/reminder/reminder_list_screen.dart';
import '../screens/reminder/reminder_form_screen.dart';
import '../screens/reminder/reminder_detail_screen.dart';
import '../screens/category/category_screen.dart';
import '../screens/broadcast/broadcast_list_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../screens/disclaimer_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/reminders',
        builder: (context, state) => const ReminderListScreen(),
      ),
      GoRoute(
        path: '/reminders/new',
        builder: (context, state) => const ReminderFormScreen(),
      ),
      GoRoute(
        path: '/reminders/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ReminderDetailScreen(reminderId: id);
        },
      ),
      GoRoute(
        path: '/reminders/:id/edit',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ReminderFormScreen(reminderId: id);
        },
      ),
      GoRoute(
        path: '/categories',
        builder: (context, state) => const CategoryScreen(),
      ),
      GoRoute(
        path: '/broadcasts',
        builder: (context, state) => const BroadcastListScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/disclaimer',
        builder: (context, state) => const DisclaimerScreen(),
      ),
    ],
  );
}
