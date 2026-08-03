import 'package:flutter/material.dart';

class BienvenidaAgroScreen extends StatelessWidget {
  static const routeName = '/bienvenida_agroconnect';
  const BienvenidaAgroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenida')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FlutterLogo(size: 120),
            const SizedBox(height: 16),
            Text('AGROCONNECT', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/inicio_productos'),
              child: const Text('Entrar'),
            ),
          ],
        ),
      ),
    );
  }
}
