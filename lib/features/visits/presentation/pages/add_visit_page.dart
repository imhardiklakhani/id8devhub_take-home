import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/visit.dart';
import '../cubit/visits_cubit.dart';

class AddVisitPage extends StatefulWidget {
  const AddVisitPage({super.key});
  @override
  State<AddVisitPage> createState() => _Form();
}

class _Form extends State<AddVisitPage> {
  final key = GlobalKey<FormState>();
  String name = '', note = '', outcome = '';
  bool saving = false;
  Future<void> submit() async {
    if (saving || !key.currentState!.validate()) return;
    setState(() => saving = true);
    final saved = await context.read<VisitsCubit>().save(name, outcome, note);
    if (!mounted) return;
    if (saved) {
      Navigator.pop(context, true);
    } else {
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not save on this device. Check storage and try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: Scaffold(
      appBar: AppBar(title: const Text('Log New Visit')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Form(
              key: key,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextFormField(
                    enabled: !saving,
                    decoration: const InputDecoration(labelText: 'Shop Name *'),
                    textCapitalization: TextCapitalization.words,
                    onChanged: (v) => name = v,
                    validator: (v) => (v ?? '').trim().characters.length < 2
                        ? 'Enter at least two characters'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Visit Outcome *',
                    ),
                    items: [
                      for (final v in Visit.outcomes)
                        DropdownMenuItem(value: v, child: Text(v)),
                    ],
                    onChanged: saving ? null : (v) => outcome = v!,
                    validator: (v) => v == null ? 'Select an outcome' : null,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    enabled: !saving,
                    decoration: const InputDecoration(
                      labelText: 'Visit Note',
                      alignLabelWithHint: true,
                    ),
                    maxLength: 500,
                    maxLines: 5,
                    onChanged: (v) => note = v,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: saving ? null : submit,
                    icon: const Icon(Icons.check),
                    label: Text(saving ? 'Saving…' : 'Save Visit'),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Visits are saved on this device, even offline.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
