import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/core/shared/auth.dart';
import 'package:food_delivery/features/home/bloc/home_bloc.dart';
import 'package:food_delivery/l10n/l10n.dart';
import 'package:food_delivery/core/router/router.dart';
import 'package:food_delivery/features/auth/bloc/auth_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // متاح على مستوى التطبيق لتجنب ProviderNotFoundException
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => HomeBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.orange,
          appBarTheme: const AppBarTheme(),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        initialRoute: '/splash',
        routes: {
          ...AppRouter.routes,
          '/splash': (context) => const SplashScreen(),
        },
      ),
    );
  }
}

/// شاشة البداية (Stateful لضمان توجيه نظيف مرة واحدة)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      final token = await getToken();
      // لو عنده توكن -> الصفحة الرئيسية (عدّل '/home' إذا مسارك مختلف)
      final nextRoute =
          (token != null && token.isNotEmpty) ? '/home' : '/onboarding1';

      if (!mounted) return;
      // نضمن أن التنقل يتم بعد أول فريم لتفادي أخطاء الـ context
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, nextRoute);
      });
    } catch (_) {
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // في حال الخطأ نعيده لصفحة تسجيل الدخول
        Navigator.pushReplacementNamed(context, '/login');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
