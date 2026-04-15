import 'package:flutter/material.dart';
import 'package:res_app/features/support/data/models/support_ticket_model.dart';
import 'package:res_app/features/support/ui/reply_support_screen.dart';

class SupportChatScreen extends StatelessWidget {
  final SupportTicketModel ticket;
  const SupportChatScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final List<SupportMessageModel> dummyMessages = [
      SupportMessageModel(id: "1", text: "I can't upload my menu logo.", sentAt: DateTime.now(), isFromOwner: true),
      SupportMessageModel(id: "2", text: "Please ensure the image is under 2MB.", sentAt: DateTime.now(), isFromOwner: false),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(ticket.subject)),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(
            builder: (_) => ReplySupportScreen(ticket: ticket),
          )),
          child: const Text("Write a Reply"),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyMessages.length,
        itemBuilder: (context, index) => _ChatBubble(message: dummyMessages[index]),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final SupportMessageModel message;
  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    bool isMe = message.isFromOwner;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
        decoration: BoxDecoration(
          color: isMe ? Colors.blue[700] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(message.text, style: TextStyle(color: isMe ? Colors.white : Colors.black87)),
      ),
    );
  }
}