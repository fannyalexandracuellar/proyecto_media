import 'package:flutter/material.dart';
import '../services/app_state.dart';

class InicioProductosScreen extends StatefulWidget {
  static const routeName = '/inicio_productos';
  const InicioProductosScreen({super.key});

  @override
  State<InicioProductosScreen> createState() => _InicioProductosScreenState();
}

class _InicioProductosScreenState extends State<InicioProductosScreen> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openDetails(ProductPublication publication) {
    AuthService.instance.setPublication(publication);
    Navigator.pushNamed(context, '/detalle_subasta').then((_) => setState(() {}));
  }

  void _openOffers(ProductPublication publication) {
    AuthService.instance.setPublication(publication);
    Navigator.pushNamed(context, '/detalle_puja').then((_) => setState(() {}));
  }

  void _openChat(ProductPublication publication) {
    if (publication.conversationCode != null) {
      Navigator.pushNamed(context, '/chat_negociacion', arguments: publication.conversationCode).then((_) => setState(() {}));
      return;
    }

    // For buyers, create a chat session on demand (simulated) and open it.
    final auth = AuthService.instance;
    final code = auth.createChatSessionWithRandomCode(publication.nombre);
    Navigator.pushNamed(context, '/chat_negociacion', arguments: code).then((_) => setState(() {}));
  }

  Widget _buildProductCard(ProductPublication publication) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.eco, color: Color(0xFF2E7D32)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(publication.nombre, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('${publication.tipo} • ${publication.cantidad} ${publication.unidad}', style: const TextStyle(color: Colors.black54)),
                    ],
                  ),
                ),
                Chip(
                  label: Text(publication.stateLabel),
                  backgroundColor: publication.isActive ? const Color(0xFFDFF0DC) : const Color(0xFFF0F0F0),
                  labelStyle: TextStyle(color: publication.isActive ? const Color(0xFF2E7D32) : Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: Text('Precio mínimo: ${AuthService.instance.formatCOPFromString(publication.precio)}', style: const TextStyle(fontWeight: FontWeight.w600))),
                const SizedBox(width: 8),
                Text(publication.remainingTime, style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(onPressed: () => _openDetails(publication), child: const Text('Ver detalles')),
                OutlinedButton(onPressed: () => _openOffers(publication), child: const Text('Hacer oferta')),
                ElevatedButton(onPressed: () => _openChat(publication), child: const Text('Abrir chat')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab() {
    final auth = AuthService.instance;
    final publications = auth.getVisiblePublications();
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 90),
          children: [
            const Text('Inicio', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Revisa las cosechas publicadas y el estado de cada subasta.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 24),
            if (publications.isEmpty)
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Aún no has publicado una cosecha', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Publica tu primera cosecha y comparte la oferta con compradores interesados.'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/publicar_y_calculadora').then((_) => setState(() {})),
                        child: const Text('Publicar cosecha'),
                      ),
                    ],
                  ),
                ),
              )
            else ...publications.map(_buildProductCard),
          ],
        ),
      ),
    );
  }

  

  Widget _buildPublishTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Publicar', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text('Completa los datos de tu cosecha y calcula el precio sugerido antes de publicar.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 24),
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Nueva publicación', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      const Text('Usa la calculadora para estimar tu precio y publica la subasta en minutos.'),
                      const SizedBox(height: 24),
                      Expanded(
                        child: Center(
                          child: ElevatedButton(
                            onPressed: () => Navigator.pushNamed(context, '/publicar_y_calculadora').then((_) => setState(() {})),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 24.0),
                              child: Text('Ir a publicar cosecha'),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab() {
    final publications = AuthService.instance.getVisiblePublications();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 90),
                children: [
          const Text('Subastas', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
          const Text('Revisa las subastas disponibles. Toca una para ver detalles, pujar o abrir chat.', style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 24),
          if (publications.isEmpty)
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('No tienes productos publicados', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Publica una cosecha para verla aquí y comenzar a recibir ofertas.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/publicar_y_calculadora').then((_) => setState(() {})),
                      child: const Text('Publicar cosecha'),
                    ),
                  ],
                ),
              ),
            )
          else ...publications.map(_buildProductCard),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    final auth = AuthService.instance;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Perfil', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Administra tu cuenta, revisa métricas y cierra sesión con seguridad.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const CircleAvatar(radius: 36, backgroundColor: Color(0xFF2E7D32), child: Icon(Icons.person, size: 36, color: Colors.white)),
                    const SizedBox(height: 16),
                    Text(auth.currentName.isNotEmpty ? auth.currentName : 'Usuario AgroConnect', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(auth.currentEmail.isNotEmpty ? auth.currentEmail : 'user@agroconnect.com', style: const TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (auth.userType == 'Comprador')
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.badge_outlined, color: Color(0xFF2E7D32)),
                      title: const Text('Tipo de usuario'),
                      trailing: Text(auth.userType),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.location_city, color: Color(0xFF2E7D32)),
                      title: const Text('Departamento'),
                      trailing: Text(auth.department),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.gavel, color: Color(0xFF2E7D32)),
                      title: const Text('Pujas realizadas'),
                      trailing: Text('${auth.chatSessions.where((s) => s.messages.any((m) => m.sender == 'Comprador')).length}'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.check_circle_outline, color: Color(0xFFF2994A)),
                      title: const Text('Compras finalizadas'),
                      trailing: Text('${auth.salesCount}'),
                    ),
                  ],
                ),
              )
            else
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.inventory_2_outlined, color: Color(0xFF2E7D32)),
                      title: const Text('Productos publicados'),
                      trailing: Text('${auth.publishedCount}'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.sell_outlined, color: Color(0xFFF2994A)),
                      title: const Text('Ventas realizadas'),
                      trailing: Text('${auth.salesCount}'),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                AuthService.instance.logoutAndClear();
                Navigator.pushNamedAndRemoveUntil(context, '/bienvenida', (route) => false);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100)),
              child: const Text('Cerrar sesión'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildChatTab() {
    final auth = AuthService.instance;
    final sessions = auth.chatSessions;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Chat', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Accede a tus conversaciones o ingresa un código para unirte.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/ingresar_codigo'), child: const Text('Ingresar código de chat')),
            const SizedBox(height: 12),
            Expanded(
              child: sessions.isEmpty
                  ? const Center(child: Text('No hay conversaciones activas.'))
                  : ListView.builder(
                      itemCount: sessions.length,
                      itemBuilder: (context, index) {
                        final s = sessions[index];
                        return ListTile(
                          title: Text(s.productName),
                          subtitle: Text(s.code),
                          trailing: IconButton(
                            icon: const Icon(Icons.open_in_new),
                            onPressed: () => Navigator.pushNamed(context, '/chat_negociacion', arguments: s.code),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final isBuyer = auth.userType == 'Comprador';

    final tabs = isBuyer
        ? <Widget>[_buildHomeTab(), _buildProductsTab(), _buildChatTab(), _buildProfileTab()]
        : <Widget>[_buildHomeTab(), _buildPublishTab(), _buildProductsTab(), _buildProfileTab()];

    final items = isBuyer
        ? <BottomNavigationBarItem>[
            const BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Inicio'),
            const BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Subastas'),
            const BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
            const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
          ]
        : <BottomNavigationBarItem>[
            const BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Inicio'),
            const BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Publicar'),
            const BottomNavigationBarItem(icon: Icon(Icons.storefront_outlined), label: 'Productos'),
            const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
          ];

    // Ensure selected index remains valid when switching user types
    final safeIndex = _selectedIndex.clamp(0, tabs.length - 1);

    return Scaffold(
      body: IndexedStack(index: safeIndex, children: tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: safeIndex,
        onTap: (i) => _selectTab(i),
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.black54,
        type: BottomNavigationBarType.fixed,
        items: items,
      ),
    );
  }
}
