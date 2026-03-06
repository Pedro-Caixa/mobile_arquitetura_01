import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_arquitetura_01/core/di/service_locator.dart';
import 'package:mobile_arquitetura_01/presentation/pages/product_list_page.dart';

void main() {
  ServiceLocator().setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ServiceLocator().productProvider,
        ),
      ],
      child: MaterialApp(
        title: 'Loja de Produtos',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const ProductListPage(),
      ),
    );
  }
}
