import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/student_profile.dart';
import '../theme/blueprint_theme.dart';

class ContactSheet extends StatelessWidget {
  const ContactSheet({
    super.key,
    required this.items,
  });

  final List<ContactItem> items;

  Future<void> _copyValue(BuildContext context, ContactItem item) async {
    await Clipboard.setData(ClipboardData(text: item.copyValue));
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(content: Text('Copied ${item.copyValue}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.blueprint;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: p.ink,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                ListTile(
                  onTap: () => _copyValue(context, items[i]),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: p.cobaltSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(items[i].icon, size: 19, color: p.cobalt),
                  ),
                  title: Text(
                    items[i].title,
                    style: TextStyle(fontSize: 12, color: p.inkMuted),
                  ),
                  subtitle: Text(
                    items[i].displayValue,
                    style: items[i].isCode
                        ? BlueprintTheme.mono(color: p.ink, size: 13.5)
                        : TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: p.ink,
                          ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Icon(
                    Icons.content_copy_rounded,
                    size: 17,
                    color: p.inkMuted,
                  ),
                ),
                if (i < items.length - 1) const Divider(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
