import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

import '../../client.dart';
import '../../core/constants/app_info.dart';
import '../../core/widgets/campus_companion.dart';

enum _Status { idle, sending, sent, error }

/// Public Contact page — submissions are stored server-side via the
/// Serverpod contact endpoint and are never exposed publicly.
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();
  _Status _status = _Status.idle;
  String? _error;

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _status = _Status.sending;
      _error = null;
    });
    try {
      await client.contact.submitMessage(
        name: _name.text.trim(),
        email: _email.text.trim(),
        subject: _subject.text.trim(),
        message: _message.text.trim(),
      );
      if (mounted) setState(() => _status = _Status.sent);
    } on ContactValidationException catch (e) {
      setState(() {
        _status = _Status.error;
        _error = e.message;
      });
    } catch (e) {
      setState(() {
        _status = _Status.error;
        _error = 'Could not send your message right now. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final form = _status == _Status.sent
        ? _SentView(
            onReset: () {
              _name.clear();
              _email.clear();
              _subject.clear();
              _message.clear();
              setState(() => _status = _Status.idle);
            },
          )
        : Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Name is required'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.mail_outline),
                  ),
                  validator: (v) {
                    final t = v?.trim() ?? '';
                    if (t.isEmpty) return 'Email is required';
                    if (!_emailRegex.hasMatch(t)) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _subject,
                  decoration: const InputDecoration(
                    labelText: 'Subject',
                    prefixIcon: Icon(Icons.subject_outlined),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Subject is required'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _message,
                  maxLines: 6,
                  maxLength: 5000,
                  decoration: const InputDecoration(
                    labelText: 'Message',
                    alignLabelWithHint: true,
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 80),
                      child: Icon(Icons.chat_bubble_outline),
                    ),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Message is required'
                      : null,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _status == _Status.sending ? null : _submit,
                    icon: _status == _Status.sending
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.send_outlined, size: 18),
                    label: Text(
                      _status == _Status.sending ? 'Sending…' : 'Send message',
                    ),
                  ),
                ),
              ],
            ),
          );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CampusCompanion(pose: MascotPose.help, size: 90),
        const SizedBox(height: 16),
        Text(
          'Contact us',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Have feedback, questions or want to help improve CivicLens? '
          'Send us a message — it goes straight to the team.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 20),
        if (CivicConfig.contactEmail.isNotEmpty)
          _ContactRow(
            icon: Icons.mail_outline,
            label: 'Email',
            value: CivicConfig.contactEmail,
          )
        else
          _ContactRow(
            icon: Icons.mail_outline,
            label: 'Email',
            value: 'Use the form — verified contact details coming soon',
          ),
        const SizedBox(height: 10),
        _ContactRow(
          icon: Icons.person_outline,
          label: 'Maintained by',
          value: CivicConfig.contactName,
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: wide
              ? Padding(
                  padding: const EdgeInsets.all(32),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: side),
                      const SizedBox(width: 48),
                      Expanded(flex: 6, child: form),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: [side, const SizedBox(height: 28), form],
                ),
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ],
    );
  }
}

class _SentView extends StatelessWidget {
  const _SentView({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CampusCompanion(pose: MascotPose.success, size: 120),
          const SizedBox(height: 20),
          Text(
            'Message sent!',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Thank you for reaching out. We will get back to you soon.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton(onPressed: onReset, child: const Text('Send another')),
        ],
      ),
    );
  }
}
