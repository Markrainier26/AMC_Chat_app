import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '/services/gemini_service.dart';
import '../utils/colors.dart'; // Make sure this import is here

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];
  final ScrollController scrollController = ScrollController();

  void addMessage(String text, bool isUser) {
    setState(() {
      // Insert new messages at the top of the list
      messages.insert(0, ChatMessage(
        text: text,
        isUserMessage: isUser,
        timestamp: DateTime.now(),
      ));
    });
  }

  Future<void> handleSend(String text) async {
    // Add the user's message immediately
    addMessage(text, true);

    // Show a "thinking" message for the AI
    addMessage('🤖 Thinking...', false);

    try {
      // Get the real response from the AI
      final aiResponse = await GeminiService.sendMessage(text);

      // Remove the "Thinking..." message
      setState(() {
        messages.removeAt(0);
      });

      // Add the AI's real response
      addMessage(aiResponse, false);
    } catch (e) {
      // If there's an error, remove "Thinking..." and show an error message
      setState(() {
        messages.removeAt(0);
      });
      addMessage('❌ Error: Could not get response.', false);
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use the light grey background color from your color file
      backgroundColor: AppColors.backgroundColor,

      // --- STYLED APP BAR ---
      appBar: AppBar(
        title: const Text(
          'Gemini Chat',
          style: TextStyle(
            // Use the white icon color for the title on the purple AppBar
            color: AppColors.iconColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Use the vibrant purple for the app bar
        backgroundColor: AppColors.appBarColor,
        // Make sure the back arrow (if present) is also white
        iconTheme: const IconThemeData(color: AppColors.iconColor),
        elevation: 2.0, // A slight shadow can look good with this theme
        shadowColor: Colors.black.withOpacity(0.2),
      ),

      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Text(
                'Send a message to start the conversation!',
                // Use the grey text color for the placeholder
                style: TextStyle(color: AppColors.secondaryTextColor),
              ),
            )
                : ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              // Reversing the list is the standard for chat UIs
              reverse: true,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(
                  message: messages[index],
                );
              },
            ),
          ),
          // Your InputBar will also need to be styled separately
          InputBar(onSendMessage: handleSend),
        ],
      ),
    );
  }
}
