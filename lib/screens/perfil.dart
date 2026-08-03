import 'package:flutter/material.dart';
import '../services/app_state.dart';

class PerfilScreen extends StatefulWidget {
  static const routeName = '/perfil';
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _visible = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: AnimatedOpacity(
        duration: const Duration(milliseconds: 500),
        opacity: _visible ? 1 : 0,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [BoxShadow(color: Color(0x110D4F34), blurRadius: 20, offset: Offset(0, 10))],
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 52,
                    backgroundColor: Color(0xFFACF26E),
                    child: Icon(Icons.person, size: 48, color: Color(0xFF0D4F34)),
                  ),
                  const SizedBox(height: 16),
                  Text(auth.currentName.isNotEmpty ? auth.currentName : 'Usuario AgroConnect', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(auth.currentEmail.isNotEmpty ? auth.currentEmail : 'user@agroconnect.com', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text('${auth.userType} • ${auth.department}', style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5DC),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Productos publicados', style: TextStyle(fontSize: 14, color: Color(0xFF538A13), fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        Text('${auth.publishedCount}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0D4F34))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFACF26E),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Ventas realizadas', style: TextStyle(fontSize: 14, color: Color(0xFF0D4F34), fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        Text('${auth.salesCount}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0D4F34))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                leading: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF0D4F34)),
                title: const Text('Mis subastas', style: TextStyle(fontWeight: FontWeight.w700)),
                trailing: const Icon(Icons.chevron_right, color: Color(0xFF0D4F34)),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                leading: const Icon(Icons.settings_outlined, color: Color(0xFF538A13)),
                title: const Text('Configuración', style: TextStyle(fontWeight: FontWeight.w700)),
                trailing: const Icon(Icons.chevron_right, color: Color(0xFF0D4F34)),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/bienvenida', (route) => false),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D4F34)),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Text('Cerrar sesión'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
