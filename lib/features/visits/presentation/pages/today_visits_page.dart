import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../cubit/visits_cubit.dart';
import '../cubit/visits_state.dart';
import '../cubit/sync_cubit.dart';
import '../cubit/sync_state.dart';
import '../widgets/visit_card.dart';
import '../widgets/empty_visits_view.dart';
import 'add_visit_page.dart';

class TodayVisitsPage extends StatelessWidget {
  const TodayVisitsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final visits = context.read<VisitsCubit>();
    final sync = context.read<SyncCubit>();
    final state = context.watch<VisitsCubit>().state;
    final status = context.watch<SyncCubit>().state;
    final busy = status is SyncInProgress;
    return BlocListener<SyncCubit, SyncState>(
      listener: (context, s) {
        if (s is! SyncInProgress || s.done > 0) visits.load();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Field Visits'),
          actions: [
            TextButton.icon(
              onPressed: busy ? null : () => sync.run(),
              icon: const Icon(Icons.sync),
              label: const Text('Sync Now'),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            final ok = await Navigator.push<bool>(
              context,
              MaterialPageRoute(builder: (_) => const AddVisitPage()),
            );
            if (ok == true && context.mounted) {
              sync.request();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Visit saved on this device.')),
              );
            }
          },
          icon: const Icon(Icons.add),
          label: const Text('Log Visit'),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: state is VisitsLoaded
                  ? RefreshIndicator(
                      onRefresh: () async {
                        await visits.load();
                        await sync.run();
                      },
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                        itemCount: 1 + state.items.length,
                        itemBuilder: (context, i) {
                          if (i > 0) return VisitCard(state.items[i - 1]);
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xff09594f),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 22,
                                  horizontal: 10,
                                ),
                                child: DefaultTextStyle(
                                  style: const TextStyle(color: Colors.white),
                                  child: Column(
                                    children: [
                                      Text(
                                        DateFormat('EEEE, d MMMM yyyy')
                                            .format(DateTime.now()),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const Divider(
                                        height: 34,
                                        color: Colors.white24,
                                      ),
                                      Wrap(
                                        alignment: WrapAlignment.center,
                                        runSpacing: 10,
                                        children: [
                                          for (final label in [
                                            'Total',
                                            'Synced',
                                            'Pending',
                                            'Failed',
                                          ])
                                            SizedBox(
                                              width: 76,
                                              child: Column(
                                                children: [
                                                  Text(
                                                    '${label == 'Total' ? state.items.length : state.count(label.toLowerCase())}',
                                                    style: const TextStyle(
                                                      fontSize: 26,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(label),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (busy)
                                LinearProgressIndicator(
                                  value: status.total == 0
                                      ? null
                                      : status.done / status.total,
                                ),
                              if (status is SyncError) Text(status.message),
                              if (status is SyncCompleted &&
                                  status.failures > 0)
                                Text(
                                  '${status.failures} failed to sync. Saved locally.',
                                ),
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    "Today's Visits",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  TextButton(
                                    onPressed: busy
                                        ? null
                                        : () => sync.run(failedOnly: true),
                                    child: const Text('Retry Failed Visits'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (state.items.isEmpty) const EmptyVisitsView(),
                            ],
                          );
                        },
                      ),
                    )
                  : state is VisitsError
                  ? Center(
                      child: TextButton(
                        onPressed: visits.load,
                        child: const Text(
                          'Could not load visits. Tap to retry.',
                        ),
                      ),
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ),
        ),
      ),
    );
  }
}
