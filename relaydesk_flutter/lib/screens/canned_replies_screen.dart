// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../theme/relaydesk_theme.dart';
import '../widgets/desk_badges.dart';
import '../widgets/ticket_dialogs.dart';

class CannedRepliesScreen extends StatelessWidget {
  const CannedRepliesScreen({
    super.key,
    required this.authToken,
    required this.replies,
    required this.isStaff,
    required this.onRefresh,
  });

  final String authToken;
  final List<CannedReply> replies;
  final bool isStaff;
  final Future<void> Function() onRefresh;

  Future<void> _openCreate(BuildContext context) async {
    final created = await showDialog<CannedReply>(
      context: context,
      builder: (_) => CreateCannedReplyDialog(authToken: authToken),
    );
    if (created != null) {
      await onRefresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Canned Replies & Macros',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Standardized responses for fast, consistent customer support.',
                      style: TextStyle(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              if (isStaff)
                FilledButton.icon(
                  onPressed: () => _openCreate(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New Template'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: replies.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final cr = replies[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                cr.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            DeskPill(
                              label: cr.category,
                              fg: RelaydeskColors.accent,
                              bg: RelaydeskColors.progressBg,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          cr.body,
                          style: const TextStyle(fontSize: 14, height: 1.45),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              'By ${cr.authorName} · Used ${cr.usageCount} times',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: RelaydeskTheme.secondaryText(context),
                              ),
                            ),
                            const Spacer(),
                            OutlinedButton.icon(
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: cr.body));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Template copied to clipboard'),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.copy, size: 15),
                              label: const Text('Copy'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
