import 'package:flutter/material.dart';

class ValidacionCodigoEntregaScreen extends StatelessWidget {
  static const routeName = '/validacion_codigo_entrega';
  const ValidacionCodigoEntregaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finalizar Transacción')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            const Text('Ingresa el código de confirmación'),
            const SizedBox(height: 12),
            TextField(decoration: const InputDecoration(hintText: 'ABC-123-XY')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {}, child: const Text('Validar código')),
          ],
        ),
      ),
    );
  }
}
