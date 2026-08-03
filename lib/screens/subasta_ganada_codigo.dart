import 'package:flutter/material.dart';
import '../services/app_state.dart';

class SubastaGanadaCodigoScreen extends StatelessWidget {
  static const routeName = '/subasta_ganada_codigo';
  const SubastaGanadaCodigoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final saleConfirmed = AuthService.instance.saleConfirmed;
    final deliveryCode = AuthService.instance.deliveryCode;
    final publication = AuthService.instance.currentPublication;

    return Scaffold(
      appBar: AppBar(title: const Text('Subasta confirmada')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: saleConfirmed && publication != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Venta confirmada con éxito.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text('Código único de entrega: $deliveryCode', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Text('Producto: ${publication.nombre}'),
                  const SizedBox(height: 8),
                  Text('Tipo: ${publication.tipo}'),
                  const SizedBox(height: 8),
                  Text('Cantidad: ${publication.cantidad} ${publication.unidad}'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('No hay venta confirmada.'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              ),
      ),
    );
  }
}
