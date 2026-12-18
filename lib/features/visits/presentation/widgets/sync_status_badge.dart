import 'package:flutter/material.dart';

class SyncStatusBadge extends StatelessWidget {
  final String status;
  const SyncStatusBadge(this.status, {super.key});
  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (status) {
      'synced' => (Colors.green.shade800, Icons.cloud_done_outlined),
      'failed' => (Colors.red.shade800, Icons.error_outline),
      _ => (Colors.orange.shade900, Icons.schedule),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .09),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 5),
          Text(
            status[0].toUpperCase() + status.substring(1),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
