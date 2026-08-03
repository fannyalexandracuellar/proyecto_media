import 'package:flutter/material.dart';
import '../services/app_state.dart';

class IniciarSesionScreen extends StatefulWidget {
  static const routeName = '/iniciar_sesion';
  const IniciarSesionScreen({super.key});

  @override
  State<IniciarSesionScreen> createState() => _IniciarSesionScreenState();
}

class _IniciarSesionScreenState extends State<IniciarSesionScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool get _canLogin {
    return _emailController.text.trim().isNotEmpty && _passwordController.text.isNotEmpty;
  }

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (!AuthService.instance.login(email, password)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Correo o contraseña incorrectos.')));
      return;
    }

    Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [BoxShadow(color: Color(0x110D4F34), blurRadius: 24, offset: Offset(0, 10))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Bienvenido', style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 10),
                    Text('Ingresa con tu correo y comienza a gestionar tus cosechas.', style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: 'Correo electrónico', prefixIcon: Icon(Icons.mail_outline)),
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock_outline)),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(onPressed: _canLogin ? _login : null, child: const Text('Iniciar sesión')),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/crear_cuenta'),
                      child: const Text('¿Aún no tienes cuenta? Regístrate'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
