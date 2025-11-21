import 'package:flutter/material.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/register_page.dart';
import 'features/farm/domain/farm.dart';
import 'features/farm/presentation/farm_list_page.dart';
import 'features/farm/presentation/farm_detail_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        if (settings.name == '/login') {
          return MaterialPageRoute(builder: (_) => const LoginPage());
        }
        if (settings.name == '/register') {
          return MaterialPageRoute(builder: (_) => const RegisterPage());
        }
        if (settings.name == '/farms') {
          return MaterialPageRoute(builder: (_) => const FarmListPage());
        }
        if (settings.name == '/farmDetail') {
          final farm = settings.arguments as Farm;
          return MaterialPageRoute(builder: (_) => FarmDetailPage(farm: farm));
        }
        return MaterialPageRoute(builder: (_) => const LoginPage());
      },
    );
  }
}
