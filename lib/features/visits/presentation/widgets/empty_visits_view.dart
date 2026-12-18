import 'package:flutter/material.dart';

class EmptyVisitsView extends StatelessWidget {
  const EmptyVisitsView({super.key});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: 70),
      Icon(
        Icons.storefront_outlined,
        size: 56,
        color: Theme.of(context).colorScheme.primary,
      ),
      const SizedBox(height: 16),
      Text(
        'No visits yet today',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 6),
      const Text('Tap Log Visit to record your first stop.'),
    ],
  );
}
