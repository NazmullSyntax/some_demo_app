// lib/screens/ai_assistant/ai_assistant_screen.dart
import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AITravelAssistantScreen extends StatefulWidget {
  const AITravelAssistantScreen({super.key});

  @override
  State<AITravelAssistantScreen> createState() =>
      _AITravelAssistantScreenState();
}

class _AITravelAssistantScreenState extends State<AITravelAssistantScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;
  final ScrollController _scrollController = ScrollController();

  final List<String> _quickReplies = [
    'Best destinations?',
    'Trip itinerary',
    'Budget tips',
    'Safety advice',
    'Weather info',
    'Local culture',
  ];

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add({
      'text': '👋 Welcome to DeshExplorer AI Assistant!\n\n'
          'I\'m here to help you plan your trip to Bangladesh.\n'
          'Ask me about destinations, itineraries, budgets, and more!',
      'isUser': false,
    });
  }

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add({
        'text': text,
        'isUser': true,
      });
      _isTyping = true;
    });

    _scrollToBottom();

    await Future.delayed(const Duration(seconds: 1));

    final response = _getAIResponse(text);

    setState(() {
      _messages.add({
        'text': response,
        'isUser': false,
      });
      _isTyping = false;
    });

    _scrollToBottom();
    _messageController.clear();
  }

  String _getAIResponse(String message) {
    final lower = message.toLowerCase();

    if (lower.contains('destination') || lower.contains('place')) {
      return 'Top destinations in Bangladesh:\n'
          '🏖️ Cox\'s Bazar - World\'s longest sea beach\n'
          '🏔️ Sylhet - Tea gardens and hills\n'
          '🌿 Sundarbans - Largest mangrove forest\n'
          '🏛️ Dhaka - Vibrant capital city\n\n'
          'Which one interests you?';
    }

    if (lower.contains('itinerary') || lower.contains('plan')) {
      return '3-day itinerary for Cox\'s Bazar:\n'
          'Day 1: Beach & Sunset\n'
          'Day 2: Himchori & Inani Beach\n'
          'Day 3: Moheshkhali Island\n\n'
          'Want details for a specific destination?';
    }

    if (lower.contains('budget') || lower.contains('cost')) {
      return 'Estimated 3-day budget:\n'
          '🏨 Hotel: Tk 6,000-15,000\n'
          '🍽️ Food: Tk 2,000-4,000\n'
          '🚐 Transport: Tk 2,000-5,000\n'
          '🎯 Activities: Tk 1,000-3,000\n\n'
          'Total: Tk 11,000-27,000';
    }

    if (lower.contains('safety') || lower.contains('secure')) {
      return 'Safety tips:\n'
          '✅ Keep emergency numbers (999)\n'
          '✅ Stay in well-lit areas\n'
          '✅ Use registered transport\n'
          '✅ Keep valuables secure\n'
          '✅ Share your itinerary\n\n'
          'Stay safe and enjoy your trip!';
    }

    return 'That\'s a great question!\n\n'
        'I can help you with:\n'
        '• Destinations and attractions\n'
        '• Travel itineraries\n'
        '• Budget planning\n'
        '• Safety tips\n'
        '• Weather information\n'
        '• Local culture\n\n'
        'What would you like to know?';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: AppTheme.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'AI Travel Assistant',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: () {
              setState(() {
                _messages.clear();
                _addWelcomeMessage();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return _buildMessage('...', false, isTyping: true);
                }
                final message = _messages[index];
                return _buildMessage(
                  message['text'],
                  message['isUser'],
                );
              },
            ),
          ),
          if (_messages.length <= 3) _buildQuickReplies(),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessage(String text, bool isUser, {bool isTyping = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.primaryColor,
              child: const Icon(
                Icons.auto_awesome,
                size: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUser ? AppTheme.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: isUser
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
              ),
              child: isTyping
                  ? SizedBox(
                      height: 20,
                      width: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildDot(0),
                          _buildDot(1),
                          _buildDot(2),
                        ],
                      ),
                    )
                  : Text(
                      text,
                      style: TextStyle(
                        color: isUser ? Colors.white : AppTheme.textPrimary,
                        fontSize: 14,
                      ),
                    ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: const Icon(
                Icons.person,
                size: 16,
                color: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildQuickReplies() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _quickReplies.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(_quickReplies[index]),
              onSelected: (_) {
                _sendMessage(_quickReplies[index]);
              },
              backgroundColor: Colors.white,
              selectedColor: AppTheme.primaryColor.withOpacity(0.1),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Ask me anything...',
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                onSubmitted: _sendMessage,
              ),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: () => _sendMessage(_messageController.text),
            child: const Icon(Icons.send),
            mini: true,
            backgroundColor: AppTheme.primaryColor,
          ),
        ],
      ),
    );
  }
}