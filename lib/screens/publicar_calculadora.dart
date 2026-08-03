import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/app_state.dart';
import '../widgets/cost_input.dart';

class PublicarCalculadoraScreen extends StatefulWidget {
  static const routeName = '/publicar_y_calculadora';
  const PublicarCalculadoraScreen({super.key});

  @override
  State<PublicarCalculadoraScreen> createState() => _PublicarCalculadoraScreenState();
}

class _PublicarCalculadoraScreenState extends State<PublicarCalculadoraScreen> {
  String? _selectedProducto;
  String? _selectedTipo;
  String? _selectedUnit;
  final _cantidad = TextEditingController();
  final _descripcion = TextEditingController();
  final _precioCalculado = TextEditingController();

  final _semillas = TextEditingController(text: '0');
  final _fertilizantes = TextEditingController(text: '0');
  final _agua = TextEditingController(text: '0');
  final _manoObra = TextEditingController(text: '0');
  final _mantenimiento = TextEditingController(text: '0');
  final _otros = TextEditingController(text: '0');

  double _totalCostos = 0.0;
  double _costoPorKg = 0.0;
  double _precioConMargen = 0.0;

  bool get _canPublish {
    return _selectedProducto != null &&
        _selectedTipo != null &&
        _cantidad.text.trim().isNotEmpty &&
        _selectedUnit != null &&
        _descripcion.text.trim().isNotEmpty &&
        _precioConMargen > 0;
  }

  void _refresh() {
    setState(() {});
  }

  bool _hasInvalidExpense() {
    final costControllers = [_semillas, _fertilizantes, _agua, _manoObra, _mantenimiento, _otros];
    for (final controller in costControllers) {
      final value = controller.text.trim();
      if (value.isEmpty) continue;
      final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
      final parsed = int.tryParse(digits) ?? 0;
      if (parsed > 0 && parsed < 1000) {
        return true;
      }
    }
    return false;
  }

  void _calcular() {
    if (_hasInvalidExpense()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cada gasto debe ser al menos COP 1.000 si se ingresa un valor.')));
      return;
    }

    double parse(String v) {
      final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
      return double.tryParse(digits) ?? 0.0;
    }

    final total = parse(_semillas.text) + parse(_fertilizantes.text) + parse(_agua.text) + parse(_manoObra.text) + parse(_mantenimiento.text) + parse(_otros.text);
    final cantidad = parse(_cantidad.text);

    if (cantidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ingresa una cantidad válida mayor a cero.')));
      return;
    }

    final costoKg = total / cantidad;
    final precioPerKg = costoKg * 1.30;

    setState(() {
      _totalCostos = total;
      _costoPorKg = costoKg;
      _precioConMargen = precioPerKg;
      _precioCalculado.text = precioPerKg > 0 ? precioPerKg.toStringAsFixed(0) : '';
    });
  }

  void _continuarPublicacion() {
    if (_selectedUnit == null || _cantidad.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selecciona la unidad y la cantidad antes de continuar.')));
      return;
    }
    final now = DateTime.now();
    final cantidad = double.tryParse(_cantidad.text.trim()) ?? 0.0;
    final precioPerKg = _precioConMargen;
    final precioTotal = (precioPerKg * cantidad).round();

    final publication = ProductPublication(
      id: now.millisecondsSinceEpoch.toString(),
      nombre: _selectedProducto!,
      tipo: _selectedTipo!,
      cantidad: _cantidad.text.trim(),
      unidad: _selectedUnit!,
      descripcion: _descripcion.text.trim(),
      precio: precioTotal.toString(),
      startDate: now,
      endDate: now.add(const Duration(hours: 24)),
    );

    AuthService.instance.setPublication(publication);
    Navigator.pushNamed(context, '/confirmar_publicacion');
  }

  @override
  void dispose() {
    _cantidad.dispose();
    _descripcion.dispose();
    _precioCalculado.dispose();
    _semillas.dispose();
    _fertilizantes.dispose();
    _agua.dispose();
    _manoObra.dispose();
    _mantenimiento.dispose();
    _otros.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Publicar cosecha')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  const Text('Selecciona el producto y el tipo para publicar tu cosecha de forma rápida y segura.'),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedProducto,
                    decoration: const InputDecoration(labelText: 'Producto', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Tomate', child: Text('Tomate')),
                      DropdownMenuItem(value: 'Cebolla', child: Text('Cebolla')),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedProducto = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedTipo,
                    decoration: const InputDecoration(labelText: 'Tipo', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Fruta', child: Text('Fruta')),
                      DropdownMenuItem(value: 'Verdura', child: Text('Verdura')),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedTipo = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _cantidad,
                          decoration: const InputDecoration(labelText: 'Cantidad', border: OutlineInputBorder()),
                          onChanged: (_) => _refresh(),
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedUnit,
                          decoration: const InputDecoration(labelText: 'Unidad', border: OutlineInputBorder()),
                          items: const [
                            DropdownMenuItem(value: 'Kg', child: Text('Kilogramos (Kg)')),
                            DropdownMenuItem(value: 'Lb', child: Text('Libras (Lb)')),
                          ],
                          onChanged: (value) {
                            setState(() => _selectedUnit = value);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _descripcion,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(labelText: 'Descripción', border: OutlineInputBorder()),
                    onChanged: (_) => _refresh(),
                  ),
                  const SizedBox(height: 20),
                  const Text('Calculadora de costos'),
                  const SizedBox(height: 12),
                  CostInput(label: 'Semillas', controller: _semillas),
                  CostInput(label: 'Fertilizantes / Insumos', controller: _fertilizantes),
                  CostInput(label: 'Agua / Riego', controller: _agua),
                  CostInput(label: 'Mano de obra', controller: _manoObra),
                  CostInput(label: 'Mantenimiento', controller: _mantenimiento),
                  CostInput(label: 'Otros gastos', controller: _otros),
                  const SizedBox(height: 8),
                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: _calcular, child: const Text('Calcular')), 
                  const SizedBox(height: 12),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('Total de costos: ${AuthService.instance.formatCOPFromNumber(_totalCostos)}'),
                          const SizedBox(height: 8),
                          Text('Costo por Kg: ${AuthService.instance.formatCOPFromNumber(_costoPorKg)}'),
                          const SizedBox(height: 8),
                          Text('Precio sugerido (+30%): ${AuthService.instance.formatCOPFromNumber(_precioConMargen)} / Kg', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: _canPublish ? _continuarPublicacion : null,
              child: const Text('Publicar Subasta'),
            ),
          ],
        ),
      ),
    );
  }
}
