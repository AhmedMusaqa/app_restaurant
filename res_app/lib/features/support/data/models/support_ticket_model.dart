enum TicketStatus { open, resolved }

class SupportTicketModel {
  final String id;
  final String subject;
  final String lastMessage;
  final DateTime updatedAt;
  final TicketStatus status;

  SupportTicketModel({
    required this.id,
    required this.subject,
    required this.lastMessage,
    required this.updatedAt,
    required this.status,
  });
}

class SupportMessageModel {
  final String id;
  final String text;
  final DateTime sentAt;
  final bool isFromOwner;

  SupportMessageModel({
    required this.id,
    required this.text,
    required this.sentAt,
    required this.isFromOwner,
  });
}