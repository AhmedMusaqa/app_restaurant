import 'package:flutter/material.dart';
import 'package:res_app/features/support/data/models/support_ticket_model.dart';

class ReplySupportScreen extends StatefulWidget {
  final SupportTicketModel ticket;
  const ReplySupportScreen({super.key, required this.ticket});

  @override
  State<ReplySupportScreen> createState() => _ReplySupportScreenState();
}

class _ReplySupportScreenState extends State<ReplySupportScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Send Reply")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: "Enter your message to support...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty) Navigator.pop(context);
                },
                child: const Text("Send Message"),
              ),
            )
          ],
        ),
      ),
    );
  }
}