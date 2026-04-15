import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'support_chat_screen.dart';
import 'package:res_app/features/support/data//models/support_ticket_model.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Support Tickets')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 2,
        itemBuilder: (context, index) {
          final ticket = SupportTicketModel(
            id: "TK-99$index",
            subject: index == 0 ? "Technical Glitch" : "Billing Inquiry",
            lastMessage: "We are reviewing your request.",
            updatedAt: DateTime.now(),
            status: index == 0 ? TicketStatus.open : TicketStatus.resolved,
          );

          return Card(
            child: ListTile(
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => SupportChatScreen(ticket: ticket),
              )),
              title: Text(ticket.subject, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(ticket.lastMessage),
              trailing: Icon(Icons.chevron_right, color: ticket.status == TicketStatus.open ? Colors.orange : Colors.green),
            ),
          );
        },
      ),
    );
  }
}