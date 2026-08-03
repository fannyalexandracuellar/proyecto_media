import 'package:flutter/material.dart';

class CrearCuentaAgroScreen extends StatelessWidget {
  static const routeName = '/crear_cuenta_agroconnect';
  const CrearCuentaAgroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta AgroConnect')),
      body: const Center(child: Text('Formulario detallado para AgroConnect (placeholder)')),
    );
  }
}
