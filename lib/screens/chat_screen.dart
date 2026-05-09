import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../services/ollama_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key}); // Corregido: añadido key parameter

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  List<Map<String, dynamic>> messages = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  Future<void> loadMessages() async {
    final data = await DatabaseService.getMessages();
    if (mounted) {
      setState(() {
        messages = data;
      });
    }
  }

  Future<void> sendMessage() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    // Guardar mensaje del usuario
    await DatabaseService.insertMessage("user", text);
    controller.clear();

    // Construir contexto del historial
    final history = await DatabaseService.getMessages();
    String prompt = history
        .map((m) {
          return "${m['role']}: ${m['content']}";
        })
        .join("\n");

    // Obtener respuesta de Ollama
    final response = await OllamaService.sendMessage(prompt);

    // Guardar respuesta del asistente
    await DatabaseService.insertMessage("assistant", response);

    // Recargar mensajes - Corregido: ya no usa await porque loadMessages es Future<void>
    await loadMessages();

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ollama Chat"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text("No hay mensajes. ¡Empieza la conversación!"),
                  )
                : ListView.builder(
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isUser = msg['role'] == 'user';
                      return ListTile(
                        leading: Icon(
                          isUser ? Icons.person : Icons.android,
                          color: isUser ? Colors.blue : Colors.green,
                        ),
                        title: Text(msg['content']),
                        subtitle: Text(
                          isUser ? "Tú" : "Asistente",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isUser ? Colors.blue : Colors.green,
                          ),
                        ),
                      );
                    },
                  ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: LinearProgressIndicator(),
            ),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Escribe tu mensaje...',
                      border: OutlineInputBorder(),
                    ),
                    enabled: !isLoading,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: isLoading ? null : sendMessage,
                  color: Colors.blue,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
