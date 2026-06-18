import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_arquitetura_01/core/di/service_locator.dart';
import 'package:mobile_arquitetura_01/presentation/pages/login_page.dart';
import 'package:mobile_arquitetura_01/presentation/pages/product_list_page.dart';
import 'package:mobile_arquitetura_01/presentation/providers/auth_provider.dart';

void main() {
  ServiceLocator().setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locator = ServiceLocator();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: locator.authProvider),
        ChangeNotifierProvider.value(value: locator.productProvider),
        ChangeNotifierProvider.value(value: locator.favoritesProvider),
      ],
      child: MaterialApp(
        title: 'Loja de Produtos',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const AuthGate(),
      ),
    );
  }
}

/// Controla o acesso: sem login, mostra a tela de login; autenticado, mostra
/// a tela principal. Garante o bloqueio de acesso sem login.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return auth.isAuthenticated
        ? const ProductListPage()
        : const LoginPage();
  }
}
