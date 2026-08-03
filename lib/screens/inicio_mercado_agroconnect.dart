import 'package:flutter/material.dart';

class InicioMercadoScreen extends StatelessWidget {
  static const routeName = '/inicio_mercado_agroconnect';
  const InicioMercadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mercado AgroConnect')),
      body: const Center(child: Text('Inicio Mercado - placeholder')),
    );
  }
}
