import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/app_state.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class UserSupportScreen extends StatefulWidget {
  const UserSupportScreen({super.key});

  @override
  State<UserSupportScreen> createState() => _UserSupportScreenState();
}

class _UserSupportScreenState extends State<UserSupportScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    // Auto scroll when new messages arrive
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    
    return Container(
      decoration: AppTheme.backgroundDecoration,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            
            const Text(
              'Support',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            
            // Chat messages
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: appState.chatMessages.isEmpty
                    ? Center(
                        child: Text(
                          'Start a conversation...',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 16,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: appState.chatMessages.length,
                        itemBuilder: (context, index) {
                          return ChatBubble(message: appState.chatMessages[index]);
                        },
                      ),
              ),
            ),
            
            // Message input
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryDark.withOpacity(0.5),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Message',
                        hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                        filled: true,
                        fillColor: AppTheme.inputBackground.withOpacity(0.5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send, color: Colors.white),
                    style: IconButton.styleFrom(
                      backgroundColor: AppTheme.buttonBlue,
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60), // Space for bottom nav
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    
    // Add user message
    context.read<AppState>().addChatMessage(
      ChatMessage(text: text, isUser: true),
    );
    
    _messageController.clear();
    
    // Simulate bot response after a short delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _generateBotResponse(text);
      }
    });
  }

  void _generateBotResponse(String userMessage) {
    String response;
    
    final lowerMessage = userMessage.toLowerCase();
    
    if (lowerMessage.contains('hello') || lowerMessage.contains('hi') || lowerMessage.contains('hallo')) {
      response = 'Hello! How can I help you with your pet today?';
    } else if (lowerMessage.contains('appointment') || lowerMessage.contains('termin')) {
      response = 'You can make an appointment in the Appointments section. Would you like me to guide you through the process?';
    } else if (lowerMessage.contains('pet') || lowerMessage.contains('tier') || lowerMessage.contains('hund') || lowerMessage.contains('katze')) {
      response = 'I can help you with pet-related questions! What would you like to know about your pet\'s health or care?';
    } else if (lowerMessage.contains('help') || lowerMessage.contains('hilfe')) {
      response = 'I\'m here to help! You can ask me about appointments, pet care, or any other questions you have.';
    } else if (lowerMessage.contains('vet') || lowerMessage.contains('doctor') || lowerMessage.contains('arzt')) {
      response = 'Our clinic has experienced veterinarians available. Would you like to schedule a consultation?';
    } else if (lowerMessage.contains('emergency') || lowerMessage.contains('notfall')) {
      response = 'For emergencies, please call our emergency hotline at +43 123 456 789 immediately!';
    } else if (lowerMessage.contains('thank') || lowerMessage.contains('danke')) {
      response = 'You\'re welcome! Is there anything else I can help you with?';
    } else {
      response = 'Thank you for your message. Our team will get back to you shortly. Is there anything specific you need help with?';
    }
    
    context.read<AppState>().addChatMessage(
      ChatMessage(text: response, isUser: false),
    );
  }
}
