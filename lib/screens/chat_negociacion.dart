import 'package:flutter/material.dart';
import '../services/app_state.dart';

class ChatNegociacionScreen extends StatefulWidget {
  static const routeName = '/chat_negociacion';
  const ChatNegociacionScreen({super.key});

  @override
  State<ChatNegociacionScreen> createState() => _ChatNegociacionScreenState();
}

class _ChatNegociacionScreenState extends State<ChatNegociacionScreen> {
  final _messageController = TextEditingController();
  final _chatCodeController = TextEditingController();
  String? _chatCode;
  ChatSession? _session;
  bool _joined = false;

  void _joinChat(BuildContext context, String code) {
    var session = AuthService.instance.getChatSession(code);
    if (session == null) {
      // Create a session with an initial automated message for the buyer flow.
      AuthService.instance.ensureChatSession(code, 'Subasta');
      session = AuthService.instance.getChatSession(code);
    }
    setState(() {
      _chatCode = code;
      _session = session;
      _joined = true;
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty || _chatCode == null) return;
    // Handle buyer message and let AuthService append automated replies as scripted.
    AuthService.instance.handleBuyerMessage(_chatCode!, text);
    _messageController.clear();
    setState(() {
      _session = AuthService.instance.getChatSession(_chatCode!);
    });
  }

  void _confirmNegotiation() {
    AuthService.instance.confirmSale();
    Navigator.pushNamedAndRemoveUntil(context, '/subasta_ganada_codigo', (route) => false);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _chatCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routeArgs = ModalRoute.of(context)?.settings.arguments;
    final providedCode = routeArgs is String ? routeArgs : null;
    if (!_joined && providedCode != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _joinChat(context, providedCode);
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Chat de negociación')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _joined && _session != null
            ? Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.chat_bubble_outline, color: Color(0xFF2E7D32)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text('Código: ${_session!.code} • ${_session!.productName}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _session!.messages.length,
                      itemBuilder: (context, index) {
                        final message = _session!.messages[index];
                        final isSeller = message.sender == 'Vendedor';
                        return Align(
                          alignment: isSeller ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isSeller ? const Color(0xFF2E7D32) : const Color(0xFFF0F0F0),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(message.sender, style: TextStyle(color: isSeller ? Colors.white70 : Colors.black54, fontSize: 12)),
                                const SizedBox(height: 6),
                                Text(message.content, style: TextStyle(color: isSeller ? Colors.white : Colors.black87)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: const InputDecoration(hintText: 'Escribe un mensaje...'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: _sendMessage,
                        icon: const Icon(Icons.send, color: Color(0xFF2E7D32)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: _confirmNegotiation, child: const Text('Confirmar negociación')),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Ingresa el código de conversación para unirte al chat.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _chatCodeController,
                    decoration: const InputDecoration(labelText: 'Código de chat', border: OutlineInputBorder()),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _chatCodeController.text.trim().isNotEmpty ? () => _joinChat(context, _chatCodeController.text.trim()) : null,
                    child: const Text('Unirse al chat'),
                  ),
                ],
              ),
      ),
    );
  }
}
