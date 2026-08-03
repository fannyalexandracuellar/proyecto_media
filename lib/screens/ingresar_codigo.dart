import 'package:flutter/material.dart';
import '../services/app_state.dart';

class IngresarCodigoScreen extends StatefulWidget {
  static const routeName = '/ingresar_codigo';
  const IngresarCodigoScreen({super.key});

  @override
  State<IngresarCodigoScreen> createState() => _IngresarCodigoScreenState();
}

class _IngresarCodigoScreenState extends State<IngresarCodigoScreen> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _ingresar() {
    final code = _codeController.text.trim();
    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ingresa un código de 6 caracteres.')));
      return;
    }
    // Ensure a session exists for navigation simplicity
    AuthService.instance.ensureChatSession(code, 'Subasta');
    Navigator.pushNamed(context, '/chat_negociacion', arguments: code);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ingresar código de chat')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Ingresa el código de 6 caracteres para unirte al chat de negociación.'),
            const SizedBox(height: 12),
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(labelText: 'Código (6 caracteres)', border: OutlineInputBorder()),
              maxLength: 6,
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _ingresar, child: const Text('Ingresar')),
          ],
        ),
      ),
    );
  }
}
