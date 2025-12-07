import 'package:bravoo/presentation/features/draw_page/draw_page_view.dart';
import 'package:bravoo/presentation/features/forgot_password/forgot_password_view.dart';
import 'package:bravoo/presentation/features/login/login_view.dart';
import 'package:bravoo/presentation/features/signup/signup_view.dart';
import 'package:bravoo/presentation/features/splash_screen/splash_screen_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _parentKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _parentKey,
  initialLocation: SplashScreenView.route.path,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: SplashScreenView.route.path,
      name: SplashScreenView.route.name,
      pageBuilder: (context, state) =>
          const MaterialPage(child: SplashScreenView()),
    ),
    GoRoute(
      path: SignUpView.route.path,
      name: SignUpView.route.name,
      builder: (context, state) => SignUpView(),
    ),
    GoRoute(
      path: LoginView.route.path,
      name: LoginView.route.name,
      builder: (context, state) => LoginView(),
    ),
    GoRoute(
      path: ForgotPasswordView.route.path,
      name: ForgotPasswordView.route.name,
      builder: (context, state) => ForgotPasswordView(),
    ),
    GoRoute(
      path: DrawPageView.route.path,
      name: DrawPageView.route.name,
      builder: (context, state) => DrawPageView(),
    ),
  ],
);
