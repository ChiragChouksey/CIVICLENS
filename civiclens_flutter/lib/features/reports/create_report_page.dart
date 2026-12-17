import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

import '../../client.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/providers/app_providers.dart';

enum _SubmitState { idle, submitting, success, error }

class CreateReportPage extends ConsumerStatefulWidget {
  const CreateReportPage({super.key});

  @override
  ConsumerState<CreateReportPage> createState() => _CreateReportPageState();
}

class _CreateReportPageState extends ConsumerState<CreateReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _location = TextEditingController();
  ReportCategory _category = ReportCategory.infrastructure;
  _SubmitState _state = _SubmitState.idle;
  String? _errorMessage;

  static const _titleMax = 120;
  static const _descMax = 4000;
  static const _locMax = 200;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _location.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _state = _SubmitState.submitting;
      _errorMessage = null;
    });
    try {
      await client.report.createReport(
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: _category,
        location: _location.text.trim(),
      );
      ref.invalidate(reportStatsProvider);
      ref.invalidate(reportsProvider);
      ref.invalidate(myReportsProvider);
      if (mounted) {
        setState(() => _state = _SubmitState.success);
      }
    } on ValidationException catch (e) {
      setState(() {
        _state = _SubmitState.error;
        _errorMessage = e.message;
      });
    } on NotAuthenticatedException {
      setState(() {
        _state = _SubmitState.error;
        _errorMessage = 'Please sign in to submit a report.';
      });
    } catch (e) {
      setState(() {
        _state = _SubmitState.error;
        _errorMessage = 'Submission failed. Please try again. ($e)';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_state == _SubmitState.success) {
      return _SuccessView(
        onDone: () => context.go('/app/reports'),
        onAnother: () {
          _title.clear();
          _description.clear();
          _location.clear();
          setState(() => _state = _SubmitState.idle);
        },
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => context.go('/app/reports'),
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(
                'Report an Issue',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Help your campus by reporting what needs attention.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _title,
                maxLength: _titleMax,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'e.g. Broken streetlight near Library',
                  prefixIcon: Icon(Icons.title_outlined),
                ),
                validator: (v) {
                  final t = v?.trim() ?? '';
                  if (t.isEmpty) return 'Please enter a title.';
                  if (t.length > _titleMax) {
                    return 'Title must be $_titleMax characters or fewer.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _description,
                maxLength: _descMax,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText:
                      'What did you see? When did it happen? Any details that '
                      'help locate or understand the issue.',
                  alignLabelWithHint: true,
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 60),
                    child: Icon(Icons.notes_outlined),
                  ),
                ),
                validator: (v) {
                  final t = v?.trim() ?? '';
                  if (t.isEmpty) return 'Please describe the issue.';
                  if (t.length > _descMax) {
                    return 'Description must be $_descMax characters or fewer.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<ReportCategory>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: [
                  for (final c in ReportCategory.values)
                    DropdownMenuItem(
                      value: c,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(c.label),
                          Text(
                            c.description,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _location,
                maxLength: _locMax,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Campus location',
                  hintText: 'e.g. Main Gate, Block C corridor, Library lawn',
                  prefixIcon: Icon(Icons.place_outlined),
                ),
                validator: (v) {
                  final t = v?.trim() ?? '';
                  if (t.isEmpty) return 'Please enter a campus location.';
                  if (t.length > _locMax) {
                    return 'Location must be $_locMax characters or fewer.';
                  }
                  return null;
                },
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.error.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.error.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    _errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _state == _SubmitState.submitting ? null : _submit,
                  icon: _state == _SubmitState.submitting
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
                    _state == _SubmitState.submitting
                        ? 'Submitting…'
                        : 'Submit Report',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView({required this.onDone, required this.onAnother});

  final VoidCallback onDone;
  final VoidCallback onAnother;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CampusCompanion(
              pose: MascotPose.success,
              size: 140,
            ),
            const SizedBox(height: 24),
            Text(
              'Report submitted!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Text(
                'Thank you for helping improve your campus. Your report is '
                'now visible to everyone and will be tracked through '
                'Open, In Progress and Resolved.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: onDone,
              child: const Text('View Reports'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: onAnother,
              child: const Text('Report another'),
            ),
          ],
        ),
      ),
    );
  }
}
