import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Handles public contact form submissions from the CivicLens website.
class ContactEndpoint extends Endpoint {
  static const _maxNameLength = 120;
  static const _maxEmailLength = 200;
  static const _maxSubjectLength = 200;
  static const _maxMessageLength = 5000;

  /// Stores a contact message in the database. Submissions are never exposed
  /// publicly; they are only retrievable server-side for the CivicLens team.
  Future<ContactMessage> submitMessage(
    Session session, {
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    final trimmedSubject = subject.trim();
    final trimmedMessage = message.trim();

    if (trimmedName.isEmpty || trimmedName.length > _maxNameLength) {
      throw ContactValidationException(
        message: 'Name must be between 1 and $_maxNameLength characters.',
      );
    }
    if (!_isPlausibleEmail(trimmedEmail) ||
        trimmedEmail.length > _maxEmailLength) {
      throw ContactValidationException(
        message: 'Please enter a valid email address.',
      );
    }
    if (trimmedSubject.isEmpty || trimmedSubject.length > _maxSubjectLength) {
      throw ContactValidationException(
        message: 'Subject must be between 1 and $_maxSubjectLength characters.',
      );
    }
    if (trimmedMessage.isEmpty || trimmedMessage.length > _maxMessageLength) {
      throw ContactValidationException(
        message: 'Message must be between 1 and $_maxMessageLength characters.',
      );
    }

    final contactMessage = ContactMessage(
      name: trimmedName,
      email: trimmedEmail,
      subject: trimmedSubject,
      message: trimmedMessage,
    );
    return ContactMessage.db.insertRow(session, contactMessage);
  }

  static bool _isPlausibleEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
  }
}
