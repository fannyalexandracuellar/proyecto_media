import 'package:flutter/material.dart';
import 'screens/bienvenida.dart';
import 'screens/bienvenida_agroconnect.dart';
import 'screens/crear_cuenta.dart';
import 'screens/crear_cuenta_agroconnect.dart';
import 'screens/iniciar_sesion.dart';
import 'screens/inicio_productos.dart';
import 'screens/inicio_mercado_agroconnect.dart';
import 'screens/publicar_calculadora.dart';
import 'screens/chat_negociacion.dart';
import 'screens/detalle_puja.dart';
import 'screens/detalle_subasta.dart';
import 'screens/confirmar_publicacion.dart';
import 'screens/confirmar_subasta.dart';
import 'screens/subasta_ganada_codigo.dart';
import 'screens/validacion_codigo_entrega.dart';
import 'screens/perfil.dart';
import 'screens/productos.dart';
import 'screens/ingresar_codigo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5DC),
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF0D4F34),
          onPrimary: Color(0xFFFFFFFF),
          secondary: Color(0xFF99B384),
          onSecondary: Color(0xFF0D4F34),
          tertiary: Color(0xFFACF26E),
          onTertiary: Color(0xFF0D4F34),
          surface: Color(0xFFFFFFFF),
          onSurface: Color(0xFF0D4F34),
          error: Color(0xFFB00020),
          onError: Color(0xFFFFFFFF),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D4F34),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 4,
          shadowColor: Color(0x220D4F34),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 0),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF0D4F34),
          unselectedItemColor: Color(0xFF99B384),
          selectedIconTheme: IconThemeData(size: 24),
          unselectedIconTheme: IconThemeData(size: 22),
          showUnselectedLabels: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF538A13),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            minimumSize: const Size.fromHeight(54),
            elevation: 2,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF0D4F34),
            side: const BorderSide(color: Color(0xFF0D4F34), width: 1.4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            minimumSize: const Size.fromHeight(54),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: const Color(0xFF0D4F34)),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFFFFFFF),
          contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(20)), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            borderSide: BorderSide(color: Color(0xFF0D4F34), width: 1.4),
          ),
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF0D4F34)),
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF0D4F34)),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF0D4F34)),
          bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF15472A), height: 1.55),
          bodyMedium: TextStyle(fontSize: 15, color: Color(0xFF425844), height: 1.45),
          labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF0D4F34)),
        ),
      ),
      initialRoute: BienvenidaScreen.routeName,
      routes: {
        BienvenidaScreen.routeName: (_) => const BienvenidaScreen(),
        BienvenidaAgroScreen.routeName: (_) => const BienvenidaAgroScreen(),
        CrearCuentaScreen.routeName: (_) => const CrearCuentaScreen(),
        CrearCuentaAgroScreen.routeName: (_) => const CrearCuentaAgroScreen(),
        IniciarSesionScreen.routeName: (_) => const IniciarSesionScreen(),
        InicioProductosScreen.routeName: (_) => const InicioProductosScreen(),
        InicioMercadoScreen.routeName: (_) => const InicioMercadoScreen(),
        PublicarCalculadoraScreen.routeName: (_) => const PublicarCalculadoraScreen(),
        ChatNegociacionScreen.routeName: (_) => const ChatNegociacionScreen(),
        DetallePujaScreen.routeName: (_) => const DetallePujaScreen(),
        DetalleSubastaScreen.routeName: (_) => const DetalleSubastaScreen(),
        ConfirmarPublicacionScreen.routeName: (_) => const ConfirmarPublicacionScreen(),
        IngresarCodigoScreen.routeName: (_) => const IngresarCodigoScreen(),
        ConfirmarSubastaScreen.routeName: (_) => const ConfirmarSubastaScreen(),
        SubastaGanadaCodigoScreen.routeName: (_) => const SubastaGanadaCodigoScreen(),
        ValidacionCodigoEntregaScreen.routeName: (_) => const ValidacionCodigoEntregaScreen(),
        PerfilScreen.routeName: (_) => const PerfilScreen(),
        ProductosScreen.routeName: (_) => const ProductosScreen(),
      },
    );
  }
}