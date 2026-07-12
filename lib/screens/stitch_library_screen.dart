import 'package:flutter/material.dart';

class StitchLibraryScreen extends StatelessWidget {
  const StitchLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Sample stitch data
    final stitches = [
      {
        'name': 'Chain Stitch (ch)',
        'desc': 'The foundational starting loop of almost all crochet projects.',
        'level': 'Beginner',
        'duration': '5 mins',
      },
      {
        'name': 'Single Crochet (sc)',
        'desc': 'The simplest, tightest stitch used in sturdy projects.',
        'level': 'Beginner',
        'duration': '10 mins',
      },
      {
        'name': 'Half Double Crochet (hdc)',
        'desc': 'A versatile stitch, slightly taller than single crochet.',
        'level': 'Intermediate',
        'duration': '12 mins',
      },
      {
        'name': 'Double Crochet (dc)',
        'desc': 'A tall, soft, and flexible stitch widely used in blankets and garments.',
        'level': 'Intermediate',
        'duration': '15 mins',
      },
      {
        'name': 'Treble Crochet (tr)',
        'desc': 'An extra-tall stitch that creates a beautifully open, lacy texture.',
        'level': 'Advanced',
        'duration': '20 mins',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Stitch Library',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        itemCount: stitches.length,
        itemBuilder: (context, index) {
          final stitch = stitches[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          stitch['level']!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 16,
                            color: theme.colorScheme.outline,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            stitch['duration']!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    stitch['name']!,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    stitch['desc']!,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.menu_book),
                        SizedBox(width: 8),
                        Text('Start Tutorial'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
