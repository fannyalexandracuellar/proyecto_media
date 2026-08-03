import 'package:flutter/material.dart';
import '../services/app_state.dart';

class ConfirmarPublicacionScreen extends StatefulWidget {
  static const routeName = '/confirmar_publicacion';
  const ConfirmarPublicacionScreen({super.key});

  @override
  State<ConfirmarPublicacionScreen> createState() => _ConfirmarPublicacionScreenState();
}

class _ConfirmarPublicacionScreenState extends State<ConfirmarPublicacionScreen> {
  bool _published = false;

  ProductPublication? get _publication => AuthService.instance.currentPublication;

  void _publish() {
    if (_publication == null) return;
    AuthService.instance.addPublication(_publication!);
    setState(() {
      _published = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar publicación')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _publication == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('No hay datos de publicación disponibles.'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              )
            : _published
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Producto publicado correctamente.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      const Text('La subasta ya está disponible para los compradores.'),
                      const SizedBox(height: 24),
                      Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Producto: ${_publication!.nombre}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 10),
                              Text('Tipo: ${_publication!.tipo}'),
                              const SizedBox(height: 6),
                              Text('Cantidad: ${_publication!.cantidad} ${_publication!.unidad}'),
                              const SizedBox(height: 6),
                              // Show price per kilogram and total price
                              Builder(builder: (context) {
                                final total = AuthService.instance.parseNumber(_publication!.precio);
                                final cantidad = int.tryParse(_publication!.cantidad) ?? 1;
                                final perKg = cantidad > 0 ? (total / cantidad) : 0;
                                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Precio por kilogramo: ${AuthService.instance.formatCOPFromNumber(perKg)} / Kg'),
                                  const SizedBox(height: 6),
                                  Text('Precio total: ${AuthService.instance.formatCOPFromString(_publication!.precio)}'),
                                ]);
                              }),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Ir al inicio')),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Revisa los detalles antes de publicar.'),
                      const SizedBox(height: 12),
                      Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Nombre: ${_publication!.nombre}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 8),
                              Text('Tipo: ${_publication!.tipo}'),
                              const SizedBox(height: 6),
                              Text('Cantidad: ${_publication!.cantidad} ${_publication!.unidad}'),
                              const SizedBox(height: 6),
                              Text('Descripción: ${_publication!.descripcion}'),
                              const SizedBox(height: 6),
                              Builder(builder: (context) {
                                final total = AuthService.instance.parseNumber(_publication!.precio);
                                final cantidad = int.tryParse(_publication!.cantidad) ?? 1;
                                final perKg = cantidad > 0 ? (total / cantidad) : 0;
                                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Precio por kilogramo: ${AuthService.instance.formatCOPFromNumber(perKg)} / Kg', style: const TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 6),
                                  Text('Precio total: ${AuthService.instance.formatCOPFromString(_publication!.precio)}'),
                                ]);
                              }),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(onPressed: _publish, child: const Text('Publicar subasta')),
                    ],
                  ),
      ),
    );
  }
}
