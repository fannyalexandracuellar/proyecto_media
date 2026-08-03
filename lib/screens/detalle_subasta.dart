import 'package:flutter/material.dart';
import '../services/app_state.dart';

class DetalleSubastaScreen extends StatelessWidget {
  static const routeName = '/detalle_subasta';
  const DetalleSubastaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final publication = AuthService.instance.currentPublication;
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de subasta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: publication == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('No hay una subasta seleccionada.', textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              )
            : ListView(
                children: [
                  Image.asset(
                    'assets/sample.jpg',
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const SizedBox(height: 200, child: Center(child: Icon(Icons.image))),
                  ),
                  const SizedBox(height: 12),
                  Text(publication.nombre, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text(publication.descripcion, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tipo: ${publication.tipo}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Cantidad: ${publication.cantidad} ${publication.unidad}'),
                          const SizedBox(height: 8),
                          Text('Departamento: ${AuthService.instance.department}'),
                          const SizedBox(height: 8),
                          const SizedBox(height: 8),
                          Builder(builder: (context) {
                            final total = AuthService.instance.parseNumber(publication.precio);
                            final cantidad = int.tryParse(publication.cantidad) ?? 1;
                            final perKg = cantidad > 0 ? (total / cantidad) : 0;
                            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text('Precio por kilogramo: ${AuthService.instance.formatCOPFromNumber(perKg)} / Kg'),
                              const SizedBox(height: 6),
                              Text('Precio total de la subasta: ${AuthService.instance.formatCOPFromString(publication.precio)}'),
                            ]);
                          }),
                          const SizedBox(height: 8),
                          Text('Estado: ${publication.stateLabel}'),
                          const SizedBox(height: 8),
                          Text('Tiempo restante: ${publication.remainingTime}'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/detalle_puja'), child: const Text('Ver pujas')),
                ],
              ),
      ),
    );
  }
}
