import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../widgets/cost_input.dart';

class DetallePujaScreen extends StatefulWidget {
  static const routeName = '/detalle_puja';
  const DetallePujaScreen({super.key});

  @override
  State<DetallePujaScreen> createState() => _DetallePujaScreenState();
}

class _DetallePujaScreenState extends State<DetallePujaScreen> {
  final _offerController = TextEditingController();

  List<BuyerOffer> get _offers => [
        BuyerOffer(comprador: 'Ana López', oferta: 'COP 1.950.000', mensaje: 'Estoy interesada en 20 sacos.'),
        BuyerOffer(comprador: 'Carlos Rojas', oferta: 'COP 2.000.000', mensaje: 'Pago en efectivo y recojo mañana.'),
        BuyerOffer(comprador: 'María Peña', oferta: 'COP 1.880.000', mensaje: '¿Incluye transporte?'),
      ];

  void _acceptOffer(BuildContext context, BuyerOffer offer) {
    final publication = AuthService.instance.currentPublication;
    if (publication == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No hay publicación seleccionada para esta oferta.')));
      return;
    }
    AuthService.instance.acceptOffer(offer, publication);
    Navigator.pushNamed(context, '/confirmar_subasta');
  }

  @override
  void dispose() {
    _offerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final isBuyer = auth.userType == 'Comprador';
    final publication = auth.currentPublication;

    if (isBuyer) {
      if (publication == null) {
        return Scaffold(
          appBar: AppBar(title: const Text('Detalle de la Puja')),
          body: Center(child: Text('No hay una subasta seleccionada.')),
        );
      }

      final minPrice = auth.parseNumber(publication.precio);
      String departamento = auth.department;
      if (publication.id == 'sim-tomate') departamento = 'Cundinamarca';
      if (publication.id == 'sim-cebolla') departamento = 'Boyacá';
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle de la Puja')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(publication.nombre, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Departamento: $departamento'),
              const SizedBox(height: 6),
              Text('Cantidad: ${publication.cantidad} ${publication.unidad}'),
              const SizedBox(height: 8),
              Text(publication.descripcion),
              const SizedBox(height: 12),
              Text('Tiempo restante: ${publication.remainingTime}'),
              const SizedBox(height: 12),
              Text('Precio mínimo: ${auth.formatCOPFromString(publication.precio)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CostInput(label: 'Tu oferta (COP)', controller: _offerController),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  final offered = auth.parseNumber(_offerController.text);
                  if (offered <= minPrice) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('La oferta debe ser mayor que el precio mínimo.')));
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Oferta enviada correctamente.')));
                  _offerController.clear();
                },
                child: const Text('Enviar oferta'),
              ),
            ],
          ),
        ),
      );
    }

    // Producer view (original)
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de puja')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _offers.length,
        itemBuilder: (context, index) {
          final offer = _offers[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(offer.comprador, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Oferta: ${offer.oferta}'),
                  const SizedBox(height: 6),
                  Text(offer.mensaje),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: () => _acceptOffer(context, offer), child: const Text('Aceptar oferta')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
