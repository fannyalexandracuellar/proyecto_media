import 'package:flutter/material.dart';
import '../services/app_state.dart';

class ProductosScreen extends StatelessWidget {
  static const routeName = '/productos';
  const ProductosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final publications = auth.getVisiblePublications();
    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: publications.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inventory_2_outlined, size: 72, color: Color(0xFF2E7D32)),
                  const SizedBox(height: 16),
                  const Text('No hay productos publicados aún.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Publica tu primera cosecha para comenzar a recibir ofertas.', textAlign: TextAlign.center),
                ],
              )
            : ListView.builder(
                itemCount: publications.length,
                itemBuilder: (context, index) {
                  final publication = publications[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(publication.nombre, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('${publication.tipo} • ${publication.cantidad} ${publication.unidad}', style: const TextStyle(color: Colors.black54)),
                          const SizedBox(height: 10),
                          Text('Precio mínimo: ${AuthService.instance.formatCOPFromString(publication.precio)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            children: [
                              OutlinedButton(
                                onPressed: () {
                                  AuthService.instance.setPublication(publication);
                                  Navigator.pushNamed(context, '/detalle_subasta');
                                },
                                child: const Text('Ver detalles'),
                              ),
                              OutlinedButton(
                                onPressed: () {
                                  AuthService.instance.setPublication(publication);
                                  Navigator.pushNamed(context, '/detalle_puja');
                                },
                                child: const Text('Hacer oferta'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  if (publication.conversationCode != null) {
                                    Navigator.pushNamed(context, '/chat_negociacion', arguments: publication.conversationCode);
                                  } else {
                                    final auth = AuthService.instance;
                                    final code = auth.createChatSessionWithRandomCode(publication.nombre);
                                    Navigator.pushNamed(context, '/chat_negociacion', arguments: code);
                                  }
                                },
                                child: const Text('Abrir chat'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
