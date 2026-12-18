import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/visit.dart';
import 'sync_status_badge.dart';

class VisitCard extends StatelessWidget {
  final Visit visit;
  const VisitCard(this.visit, {super.key});
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  visit.shopName,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              SyncStatusBadge(visit.syncStatus),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            visit.outcome,
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (visit.note != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(visit.note!),
            ),
          const SizedBox(height: 12),
          Text(
            DateFormat.jm().format(visit.createdAt.toLocal()),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    ),
  );
}
