import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), actions: [
        IconButton(icon: const Icon(Icons.done_all), onPressed: () {}, tooltip: "Mark all as read")
      ]),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: 5,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return Container(
            color: index < 2 ? Colors.blue.withOpacity(0.05) : null,
            child: ListTile(
              leading: _buildIcon(index),
              title: Text("Order #552$index Update", style: TextStyle(fontWeight: index < 2 ? FontWeight.bold : FontWeight.normal)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Customer has requested a change in delivery time."),
                  const SizedBox(height: 4),
                  Text(timeago.format(DateTime.now().subtract(Duration(hours: index))), style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }

  Widget _buildIcon(int index) {
    return CircleAvatar(
      backgroundColor: index % 2 == 0 ? Colors.green[50] : Colors.blue[50],
      child: Icon(index % 2 == 0 ? Icons.shopping_cart : Icons.info_outline, size: 20, color: index % 2 == 0 ? Colors.green : Colors.blue),
    );
  }
}