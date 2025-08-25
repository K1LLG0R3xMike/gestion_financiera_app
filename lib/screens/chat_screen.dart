import 'package:flutter/material.dart';
import '../styles/chat_styles.dart';
import 'bottom_navigation.dart';
class Message {
  final int id;
  final String type; // 'user' or 'ai'
  final String content;
  final String timestamp;

  Message({
    required this.id,
    required this.type,
    required this.content,
    required this.timestamp,
  });
}

class ChatScreen extends StatefulWidget {
  final bool isDarkMode;

  const ChatScreen({super.key, required this.isDarkMode});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List<Message> messages = [
    Message(
      id: 1,
      type: 'ai',
      content: '¡Hola! Soy tu asistente financiero IA. ¿En qué puedo ayudarte hoy?',
      timestamp: '10:30',
    ),
    Message(
      id: 2,
      type: 'user',
      content: '¿Cómo están mis ventas este mes?',
      timestamp: '10:31',
    ),
    Message(
      id: 3,
      type: 'ai',
      content:
          'Tus ventas van muy bien este mes. Has generado \$12,450 en ingresos, lo que representa un aumento del 15% comparado con el mes anterior. Tu producto más vendido ha sido la Camiseta Básica con 45 unidades vendidas.',
      timestamp: '10:31',
    ),
  ];
  String newMessage = '';
  final TextEditingController messageController = TextEditingController();

  void handleSendMessage() {
    if (newMessage.trim().isNotEmpty) {
      final userMessage = Message(
        id: messages.length + 1,
        type: 'user',
        content: newMessage,
        timestamp: TimeOfDay.now().format(context),
      );
      setState(() {
        messages.add(userMessage);
        newMessage = '';
        messageController.clear();
      });

      // Simular respuesta de IA
      Future.delayed(Duration(seconds: 1), () {
        final aiMessage = Message(
          id: messages.length + 1,
          type: 'ai',
          content:
              'Gracias por tu pregunta. Estoy analizando la información y te daré una respuesta detallada en un momento.',
          timestamp: TimeOfDay.now().format(context),
        );
        setState(() {
          messages.add(aiMessage);
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.isDarkMode;
    return Scaffold(
      backgroundColor: dark ? Colors.grey[850] : Colors.grey[50],
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    color: dark ? Colors.grey[800] : Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.orange,
                        radius: 20,
                        child: Icon(Icons.smart_toy, color: Colors.white, size: 22),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Asistente FinanceAI',
                            style: chatHeaderTitleStyle(dark),
                          ),
                          Text(
                            'En línea • Responde en segundos',
                            style: chatHeaderSubtitleStyle(dark),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Messages
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      final isUser = message.type == 'user';
                      return Row(
                        mainAxisAlignment:
                            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isUser)
                            CircleAvatar(
                              backgroundColor: Colors.orange,
                              radius: 16,
                              child: Icon(Icons.smart_toy, color: Colors.white, size: 16),
                            ),
                          SizedBox(width: 8),
                          Flexible(
                            child: Column(
                              crossAxisAlignment:
                                  isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 4),
                                  padding: EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: isUser
                                        ? Colors.orange
                                        : (dark ? Colors.grey[700] : Colors.white),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isUser
                                          ? Colors.orange
                                          : (dark ? Colors.grey[600]! : Colors.grey[300]!),
                                    ),
                                  ),
                                  child: Text(
                                    message.content,
                                    style: chatBubbleTextStyle(isUser, dark),
                                  ),
                                ),
                                Text(
                                  message.timestamp,
                                  style: chatTimestampStyle(dark),
                                  textAlign: isUser ? TextAlign.right : TextAlign.left,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8),
                          if (isUser)
                            CircleAvatar(
                              backgroundColor: Colors.grey[500],
                              radius: 16,
                              child: Icon(Icons.person, color: Colors.white, size: 16),
                            ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 80),
              ],
            ),
            // Input Area
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: dark ? Colors.grey[800] : Colors.white,
                  border: Border(
                    top: BorderSide(
                      color: dark ? Colors.grey[700]! : Colors.grey[300]!,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.attach_file,
                          color: dark ? Colors.grey[400] : Colors.grey[500]),
                      onPressed: () {},
                    ),
                    Expanded(
                      child: Stack(
                        children: [
                          TextField(
                            controller: messageController,
                            onChanged: (val) => setState(() => newMessage = val),
                            onSubmitted: (_) => handleSendMessage(),
                            decoration: InputDecoration(
                              hintText: 'Escribe tu mensaje...',
                              filled: true,
                              fillColor: dark ? Colors.grey[700] : Colors.grey[100],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: dark ? Colors.grey[600]! : Colors.grey[300]!,
                                ),
                              ),
                              contentPadding: EdgeInsets.only(
                                  left: 16, right: 48, top: 12, bottom: 12),
                            ),
                            style: chatInputTextStyle(dark),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            bottom: 0,
                            child: IconButton(
                              icon: Icon(Icons.mic,
                                  color: dark ? Colors.grey[400] : Colors.grey[500]),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      onPressed: newMessage.trim().isEmpty ? null : handleSendMessage,
                      child: Icon(Icons.send, size: 20),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/dashboard');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/business');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/ia');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/chat');
              break;
            case 4:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
            case 5:
              Navigator.pushReplacementNamed(context, '/settings');
              break;
          }
        },
        isDarkMode: dark,
      ),
    );
  }
}