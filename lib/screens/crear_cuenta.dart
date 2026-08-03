import 'package:flutter/material.dart';
import '../services/app_state.dart';

class CrearCuentaScreen extends StatefulWidget {
  static const routeName = '/crear_cuenta';
  const CrearCuentaScreen({super.key});

  @override
  State<CrearCuentaScreen> createState() => _CrearCuentaScreenState();
}

class _CrearCuentaScreenState extends State<CrearCuentaScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _selectedUserType;
  String? _selectedDepartment;

  bool get _canCreate {
    return _nameController.text.trim().isNotEmpty &&
        _emailController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _passwordController.text == _confirmController.text &&
        _selectedUserType != null &&
        _selectedDepartment != null;
  }

  void _createAccount() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Por favor completa todos los campos.')));
      return;
    }

    if (password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Las contraseñas no coinciden.')));
      return;
    }

    if (_selectedUserType == null || _selectedDepartment == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selecciona el tipo de usuario y el departamento.')));
      return;
    }

    final registered = AuthService.instance.register(name, email, password, _selectedUserType!, _selectedDepartment!);
    if (!registered) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No se pudo crear la cuenta.')));
      return;
    }

    Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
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
                              Text('Crear nueva cuenta', style: theme.textTheme.headlineSmall),
                              const SizedBox(height: 10),
                              Text('Regístrate y comienza a publicar tus cosechas en minutos.', style: theme.textTheme.bodyLarge),
                              const SizedBox(height: 24),
                              TextField(
                                controller: _nameController,
                                decoration: const InputDecoration(labelText: 'Nombre', prefixIcon: Icon(Icons.person_outline)),
                                onChanged: (_) => setState(() {}),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(labelText: 'Correo', prefixIcon: Icon(Icons.mail_outline)),
                                onChanged: (_) => setState(() {}),
                              ),
                              const SizedBox(height: 16),
                              DropdownButtonFormField<String>(
                                initialValue: _selectedUserType,
                                decoration: const InputDecoration(labelText: 'Tipo de usuario', prefixIcon: Icon(Icons.person_pin)),
                                items: const [
                                  DropdownMenuItem(value: 'Productor', child: Text('Productor')),
                                  DropdownMenuItem(value: 'Comprador', child: Text('Comprador')),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    _selectedUserType = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 16),
                              DropdownButtonFormField<String>(
                                initialValue: _selectedDepartment,
                                decoration: const InputDecoration(labelText: 'Departamento', prefixIcon: Icon(Icons.map)),
                                items: const [
                                  DropdownMenuItem(value: 'Antioquia', child: Text('Antioquia')),
                                  DropdownMenuItem(value: 'Cundinamarca', child: Text('Cundinamarca')),
                                  DropdownMenuItem(value: 'Valle del Cauca', child: Text('Valle del Cauca')),
                                  DropdownMenuItem(value: 'Tolima', child: Text('Tolima')),
                                  DropdownMenuItem(value: 'Santander', child: Text('Santander')),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    _selectedDepartment = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _passwordController,
                                obscureText: true,
                                decoration: const InputDecoration(labelText: 'Contraseña', prefixIcon: Icon(Icons.lock_outline)),
                                onChanged: (_) => setState(() {}),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _confirmController,
                                obscureText: true,
                                decoration: const InputDecoration(labelText: 'Confirmar contraseña', prefixIcon: Icon(Icons.lock_open)),
                                onChanged: (_) => setState(() {}),
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: _canCreate ? _createAccount : null,
                          child: const Text('Crear cuenta'),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
