import 'dart:math';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  String? _name;
  String? _email;
  String? _password;
  String? _userType;
  String? _department;
  bool _loggedIn = false;
  final List<ProductPublication> _publications = [];
  ProductPublication? _currentPublication;
  BuyerOffer? _acceptedOffer;
  bool _saleConfirmed = false;
  String? _deliveryCode;
  final List<ChatSession> _chatSessions = [];
  int _salesConfirmed = 0;

  bool get isRegistered => _email != null && _password != null;
  bool get isLoggedIn => _loggedIn;
  String get currentName => _name ?? '';
  String get currentEmail => _email ?? '';
  String get userType => _userType ?? 'Productor';
  String get department => _department ?? 'N/A';
  List<ProductPublication> get publications => List.unmodifiable(_publications);
  int get publishedCount => _publications.length;
  int get salesCount => _salesConfirmed;
  ProductPublication? get currentPublication => _currentPublication;
  BuyerOffer? get acceptedOffer => _acceptedOffer;
  bool get saleConfirmed => _saleConfirmed;
  String get deliveryCode => _deliveryCode ?? '';

  bool register(String name, String email, String password, String userType, String department) {
    if (name.isEmpty || email.isEmpty || password.isEmpty || userType.isEmpty || department.isEmpty) return false;
    _name = name;
    _email = email;
    _password = password;
    _userType = userType;
    _department = department;
    _loggedIn = true;
    return true;
  }

  bool login(String email, String password) {
    if (!isRegistered) return false;
    if (email.trim().toLowerCase() == _email?.trim().toLowerCase() && password == _password) {
      _loggedIn = true;
      return true;
    }
    return false;
  }

  void logout() {
    _loggedIn = false;
  }

  /// Log out and clear user-specific state.
  /// Does not remove publications to avoid changing producer data.
  void logoutAndClear() {
    _loggedIn = false;
    _name = null;
    _email = null;
    _password = null;
    _userType = null;
    _department = null;
    _currentPublication = null;
    _acceptedOffer = null;
    _deliveryCode = null;
  }

  void setPublication(ProductPublication publication) {
    _currentPublication = publication;
    _saleConfirmed = false;
    _acceptedOffer = null;
    _deliveryCode = null;
  }

  void addPublication(ProductPublication publication) {
    _publications.add(publication);
    _currentPublication = publication;
    _saleConfirmed = false;
    _acceptedOffer = null;
    _deliveryCode = null;
  }

  void clearPublication() {
    _currentPublication = null;
    _acceptedOffer = null;
    _saleConfirmed = false;
    _deliveryCode = null;
  }

  void acceptOffer(BuyerOffer offer, ProductPublication publication) {
    _acceptedOffer = offer;
    _saleConfirmed = false;
    _deliveryCode = null;
    _currentPublication = publication;

    final conversationCode = _generateChatCode(prefix: 'AGRO');
    final updatedPublication = publication.copyWith(
      acceptedOffer: offer,
      conversationCode: conversationCode,
    );
    _replacePublication(publication, updatedPublication);
    _currentPublication = updatedPublication;

    final chat = ChatSession(
      code: conversationCode,
      productName: publication.nombre,
      messages: [
        ChatMessage(sender: 'Comprador', content: 'Buenos días.', timestamp: DateTime.now()),
        ChatMessage(sender: 'Vendedor', content: '¿Cuándo podemos realizar la entrega?', timestamp: DateTime.now().add(const Duration(seconds: 1))),
        ChatMessage(sender: 'Vendedor', content: 'Allá nos vemos. Quedo atento para la entrega.', timestamp: DateTime.now().add(const Duration(seconds: 2))),
      ],
    );
    _chatSessions.removeWhere((chat) => chat.code == conversationCode);
    _chatSessions.add(chat);
  }

  void confirmSale() {
    if (_acceptedOffer == null || _currentPublication == null) return;
    if (!_saleConfirmed) {
      _saleConfirmed = true;
      _salesConfirmed += 1;
    }
    _deliveryCode ??= _generateChatCode(prefix: 'ENT-');
  }

  ChatSession? getChatSession(String code) {
    try {
      return _chatSessions.firstWhere((chat) => chat.code == code);
    } catch (_) {
      return null;
    }
  }

  // Expose chat sessions for UI
  List<ChatSession> get chatSessions => List.unmodifiable(_chatSessions);

  // Auto-reply step tracking per chat code
  final Map<String, int> _chatAutoStep = {};

  /// Create a chat session if it doesn't exist and seed the initial automated message.
  String createChatSessionWithRandomCode(String productName) {
    final code = _generateChatCode(prefix: 'AGRO');
    if (getChatSession(code) == null) {
      final session = ChatSession(code: code, productName: productName, messages: [
        ChatMessage(sender: 'Vendedor', content: 'Hola, ¿cómo estás? Me interesa tu oferta.', timestamp: DateTime.now()),
      ]);
      _chatSessions.add(session);
      _chatAutoStep[code] = 0;
    }
    return code;
  }

  /// Ensure a chat session exists for [code], creating one with initial automated message if needed.
  void ensureChatSession(String code, String productName) {
    final existing = getChatSession(code);
    if (existing != null) return;
    final session = ChatSession(code: code, productName: productName, messages: [
      ChatMessage(sender: 'Vendedor', content: 'Hola, ¿cómo estás? Me interesa tu oferta.', timestamp: DateTime.now()),
    ]);
    _chatSessions.add(session);
    _chatAutoStep[code] = 0;
  }

  /// Handle a message sent by the buyer and append automatic vendor replies following the scripted flow.
  void handleBuyerMessage(String code, String message) {
    var session = getChatSession(code);
    if (session == null) return;
    session.messages.add(ChatMessage(sender: 'Comprador', content: message, timestamp: DateTime.now()));

    final step = _chatAutoStep[code] ?? 0;
    if (step == 0) {
      session.messages.add(ChatMessage(sender: 'Vendedor', content: 'Perfecto. ¿Dónde podemos encontrarnos para realizar la entrega?', timestamp: DateTime.now().add(const Duration(seconds: 1))));
      _chatAutoStep[code] = 1;
    } else if (step == 1) {
      session.messages.add(ChatMessage(sender: 'Vendedor', content: 'Excelente. Muchas gracias. Nos vemos en el lugar acordado.', timestamp: DateTime.now().add(const Duration(seconds: 1))));
      _chatAutoStep[code] = 2;
    }
  }

  void sendChatMessage(String code, String sender, String message) {
    final session = getChatSession(code);
    if (session == null) return;
    session.messages.add(ChatMessage(sender: sender, content: message, timestamp: DateTime.now()));
    // No automatic replies here to avoid repeated messages; initial messages are seeded when an offer is accepted.
  }

  // Utilities for currency formatting/parsing (Colombian style: thousands with dot)
  String formatCOPFromNumber(num value) {
    final intValue = value.round();
    return '\$${_formatDigits(intValue.toString())}';
  }

  String formatCOPFromString(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '\$0';
    return '\$${_formatDigits(digits)}';
  }

  int parseNumber(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return 0;
    return int.tryParse(digits) ?? 0;
  }

  String _formatDigits(String digits) {
    final buffer = StringBuffer();
    int count = 0;
    for (int i = digits.length - 1; i >= 0; i--) {
      buffer.write(digits[i]);
      count++;
      if (count % 3 == 0 && i != 0) buffer.write('.');
    }
    return buffer.toString().split('').reversed.join();
  }

  void _replacePublication(ProductPublication oldPublication, ProductPublication updatedPublication) {
    final index = _publications.indexWhere((item) => item.id == oldPublication.id);
    if (index >= 0) {
      _publications[index] = updatedPublication;
    }
  }

  String _generateChatCode({String prefix = ''}) {
    final random = Random();
    final number = 100000 + random.nextInt(900000);
    return '$prefix$number';
  }

  /// Return publications visible to the current user.
  /// For buyers we return a set of simulated auctions; for producers we return actual publications.
  List<ProductPublication> getVisiblePublications() {
    if (_userType == 'Comprador') {
      final now = DateTime.now();
      final tomateCost = 1000000; // COP
      final tomateQty = 600; // kg
      final tomatePrecioPerKg = ((tomateCost / tomateQty) * 1.30).round();
      final tomate = ProductPublication(
        id: 'sim-tomate',
        nombre: 'Tomate Chonto',
        tipo: 'Tomate',
        cantidad: '600',
        unidad: 'Kg',
        descripcion: 'Tomate fresco de excelente calidad, recién cosechado, ideal para comercialización y consumo.',
        precio: (tomatePrecioPerKg * tomateQty).toString(),
        startDate: now,
        endDate: now.add(const Duration(hours: 48)),
      );

      final cebollaCost = 1200000;
      final cebollaQty = 800;
      final cebollaPrecioPerKg = ((cebollaCost / cebollaQty) * 1.30).round();
      final cebolla = ProductPublication(
        id: 'sim-cebolla',
        nombre: 'Cebolla Cabezona',
        tipo: 'Cebolla',
        cantidad: '800',
        unidad: 'Kg',
        descripcion: 'Cebolla de excelente calidad, seleccionada para distribución nacional.',
        precio: (cebollaPrecioPerKg * cebollaQty).toString(),
        startDate: now,
        endDate: now.add(const Duration(hours: 48)),
      );

      return [tomate, cebolla];
    }
    return List.unmodifiable(_publications);
  }
}

class ProductPublication {
  final String id;
  final String nombre;
  final String tipo;
  final String cantidad;
  final String unidad;
  final String descripcion;
  final String precio;
  final DateTime startDate;
  final DateTime endDate;
  final BuyerOffer? acceptedOffer;
  final String? conversationCode;

  ProductPublication({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.cantidad,
    required this.unidad,
    required this.descripcion,
    required this.precio,
    required this.startDate,
    required this.endDate,
    this.acceptedOffer,
    this.conversationCode,
  });

  bool get isActive => DateTime.now().isBefore(endDate);

  String get stateLabel => isActive ? 'Activa' : 'Finalizada';

  String get remainingTime {
    final now = DateTime.now();
    if (!isActive) return '00:00:00';
    final diff = endDate.difference(now);
    final hours = diff.inHours.toString().padLeft(2, '0');
    final minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (diff.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  ProductPublication copyWith({
    String? id,
    String? nombre,
    String? tipo,
    String? cantidad,
    String? unidad,
    String? descripcion,
    String? precio,
    DateTime? startDate,
    DateTime? endDate,
    BuyerOffer? acceptedOffer,
    String? conversationCode,
  }) {
    return ProductPublication(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      cantidad: cantidad ?? this.cantidad,
      unidad: unidad ?? this.unidad,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      acceptedOffer: acceptedOffer ?? this.acceptedOffer,
      conversationCode: conversationCode ?? this.conversationCode,
    );
  }
}

class BuyerOffer {
  final String comprador;
  final String oferta;
  final String mensaje;

  BuyerOffer({
    required this.comprador,
    required this.oferta,
    required this.mensaje,
  });
}

class ChatMessage {
  final String sender;
  final String content;
  final DateTime timestamp;

  ChatMessage({
    required this.sender,
    required this.content,
    required this.timestamp,
  });
}

class ChatSession {
  final String code;
  final String productName;
  final List<ChatMessage> messages;

  ChatSession({
    required this.code,
    required this.productName,
    required this.messages,
  });
}
