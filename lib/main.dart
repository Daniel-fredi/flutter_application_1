import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';


import 'view/login.dart';
import 'view/principal.dart';
import 'view/cardapio.dart';
import 'view/50_sabores.dart';
import 'view/100_sabores.dart';
import 'view/resumopedido.dart';
import 'view/registrar.dart';
import 'view/esqueci_senha.dart';
import 'view/sobre.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

    
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/registrar': (context) => const RegistrarScreen(),
        '/home': (context) => const PrincipalScreen(),
        '/cardapio': (context) => const CardapioScreen(),
        '/sabores50': (context) => const Sabores50Screen(),
        '/sabores100': (context) => const Sabores100Screen(),
        '/resumo': (context) => const ResumoPedidoScreen(),
        '/esqueci': (context) => const EsqueciSenhaScreen(),
        '/sobre': (context) => const SobreScreen(),
      },
    );
  }
}