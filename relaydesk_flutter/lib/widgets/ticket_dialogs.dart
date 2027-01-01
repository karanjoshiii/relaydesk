// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../client.dart';
import '../theme/relaydesk_theme.dart';

class CreateTicketDialog extends StatefulWidget {
  const CreateTicketDialog({
    super.key,
    required this.authToken,
    required this.queues,
  });

  final String authToken;
  final List<SupportQueue> queues;

  @override
  State<CreateTicketDialog> createState() => _CreateTicketDialogState();
}

class _CreateTicketDialogState extends State<CreateTicketDialog> {
  final _formKey = GlobalKey<FormState>();
  final _subjectCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _tagsCtrl = TextEditingController();
  late int _queueId;
  TicketPriority _priority = TicketPriority.medium;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _queueId = widget.queues.first.id!;
  }

  @override
  void dispose() {
    _subjectCtrl.dispose();
    _descCtrl.dispose();
    _tagsCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final created = await client.ticket.createTicket(
        authToken: widget.authToken,
        subject: _subjectCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        priority: _priority,
        queueId: _queueId,
        tags: _tagsCtrl.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(created);
    } catch (e) {
      setState(() {
        _error = e.toString();
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Submit Support Ticket'),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: const TextStyle(color: RelaydeskColors.urgentColor),
                  ),
                  const SizedBox(height: 10),
                ],
                TextFormField(
                  controller: _subjectCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Subject',
                    hintText: 'e.g. Unable to export monthly GST invoice',
                  ),
                  validator: (v) => (v == null || v.trim().length < 4)
                      ? 'Enter at least 4 characters'
                      : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _queueId,
                        decoration: const InputDecoration(labelText: 'Queue'),
                        items: widget.queues
                            .map(
                              (q) => DropdownMenuItem(
                                value: q.id!,
                                child: Text(q.name),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _queueId = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<TicketPriority>(
                        initialValue: _priority,
                        decoration:
                            const InputDecoration(labelText: 'Priority'),
                        items: TicketPriority.values
                            .map(
                              (p) => DropdownMenuItem(
                                value: p,
                                child: Text(RelaydeskTheme.priorityLabel(p)),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _priority = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Details',
                    hintText: 'Describe the issue, steps, or request IDs...',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Details are required'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _tagsCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Tags (comma-separated, optional)',
                    hintText: 'billing,sso,urgent',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: const Text('Create Ticket'),
        ),
      ],
    );
  }
}

class CreateQueueDialog extends StatefulWidget {
  const CreateQueueDialog({super.key, required this.authToken});

  final String authToken;

  @override
  State<CreateQueueDialog> createState() => _CreateQueueDialogState();
}

class _CreateQueueDialogState extends State<CreateQueueDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _firstRespCtrl = TextEditingController(text: '20');
  final _resolveCtrl = TextEditingController(text: '180');
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _firstRespCtrl.dispose();
    _resolveCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final created = await client.queue.createQueue(
        authToken: widget.authToken,
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        slaFirstResponseMinutes: int.tryParse(_firstRespCtrl.text) ?? 20,
        slaResolutionMinutes: int.tryParse(_resolveCtrl.text) ?? 180,
      );
      if (mounted) Navigator.of(context).pop(created);
    } catch (e) {
      setState(() {
        _error = e.toString();
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Support Queue'),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null) ...[
                Text(
                  _error!,
                  style: const TextStyle(color: RelaydeskColors.urgentColor),
                ),
                const SizedBox(height: 10),
              ],
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Queue Name'),
                validator: (v) => (v == null || v.trim().length < 2)
                    ? 'Minimum 2 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _firstRespCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'First Response SLA (m)',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _resolveCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Resolution SLA (m)',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: const Text('Save Queue'),
        ),
      ],
    );
  }
}

class CreateCannedReplyDialog extends StatefulWidget {
  const CreateCannedReplyDialog({super.key, required this.authToken});

  final String authToken;

  @override
  State<CreateCannedReplyDialog> createState() =>
      _CreateCannedReplyDialogState();
}

class _CreateCannedReplyDialogState extends State<CreateCannedReplyDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  String _category = 'Billing';
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final created = await client.queue.createCannedReply(
        authToken: widget.authToken,
        title: _titleCtrl.text.trim(),
        category: _category,
        body: _bodyCtrl.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(created);
    } catch (e) {
      setState(() {
        _error = e.toString();
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Canned Reply'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null) ...[
                Text(
                  _error!,
                  style: const TextStyle(color: RelaydeskColors.urgentColor),
                ),
                const SizedBox(height: 10),
              ],
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => (v == null || v.trim().length < 3)
                    ? 'Minimum 3 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: const [
                  DropdownMenuItem(value: 'Billing', child: Text('Billing')),
                  DropdownMenuItem(value: 'API', child: Text('API')),
                  DropdownMenuItem(value: 'Security', child: Text('Security')),
                  DropdownMenuItem(
                    value: 'Diagnostics',
                    child: Text('Diagnostics'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _bodyCtrl,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Reply Template'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Body is required'
                    : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: const Text('Save Template'),
        ),
      ],
    );
  }
}
