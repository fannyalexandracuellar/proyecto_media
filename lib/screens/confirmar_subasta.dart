import 'package:flutter/material.dart';
import '../services/app_state.dart';

class ConfirmarSubastaScreen extends StatefulWidget {
  static const routeName = '/confirmar_subasta';
  const ConfirmarSubastaScreen({super.key});

  @override
  State<ConfirmarSubastaScreen> createState() => _ConfirmarSubastaScreenState();
}

class _ConfirmarSubastaScreenState extends State<ConfirmarSubastaScreen> {
  BuyerOffer? get _acceptedOffer => AuthService.instance.acceptedOffer;
  ProductPublication? get _publication => AuthService.instance.currentPublication;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar subasta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _acceptedOffer == null || _publication == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('No hay oferta seleccionada para confirmar.'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('La oferta fue aceptada. Ingresa al chat con el código generado.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Producto: ${_publication!.nombre}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 8),
                          Text('Tipo: ${_publication!.tipo}'),
                          const SizedBox(height: 6),
                          Text('Cantidad: ${_publication!.cantidad} ${_publication!.unidad}'),
                          const SizedBox(height: 6),
                          Text('Precio sugerido: ${AuthService.instance.formatCOPFromString(_publication!.precio)}'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Código de chat', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(_publication!.conversationCode ?? 'Generando código...'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _publication!.conversationCode != null
                        ? () => Navigator.pushNamed(context, '/chat_negociacion', arguments: _publication!.conversationCode)
                        : null,
                    child: const Text('Entrar al chat'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/inicio_productos', (route) => false), child: const Text('Volver al inicio')),
                ],
              ),
      ),
    );
  }
}
