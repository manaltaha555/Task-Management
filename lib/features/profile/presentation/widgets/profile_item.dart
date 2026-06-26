import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: scheme.primaryContainer.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: scheme.primary),
      ),
      title: Text(
        title,
        style: textTheme.labelMedium!.copyWith(color: scheme.onSurfaceVariant),
      ),
      subtitle: Text(
        value,
        style: textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w600),
      ),
      dense: true,
      minLeadingWidth: 0,
      horizontalTitleGap: 12,
    );
  }
}
