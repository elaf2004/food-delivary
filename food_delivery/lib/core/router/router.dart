import 'package:flutter/material.dart';
import 'package:food_delivery/app/view/on_boarding1.dart';
import 'package:food_delivery/app/view/on_boarding2.dart';
import 'package:food_delivery/app/view/on_boarding3.dart';
import 'package:food_delivery/features/auth/view/login_view.dart';
import 'package:food_delivery/features/auth/view/singup_view.dart';
import 'package:food_delivery/features/home/view/home_view.dart';

class AppRouter {
  static Map<String, WidgetBuilder> routes = {
    '/onboarding1': (context) => const OnBoarding1(),
    '/onboarding2': (context) => const OnBoarding2(),
    '/onboarding3': (context) => const OnBoarding3(),
    '/login' : (context) => const LoginView(),
    '/signup': (context) => const SingupView(),
    '/home' : (context) => const HomeView()
  };
}
