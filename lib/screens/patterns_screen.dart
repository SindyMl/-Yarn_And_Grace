import 'package:flutter/material.dart';

class PatternsScreen extends StatelessWidget {
  const PatternsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Sample pattern projects
    final patterns = [
      {
        'title': 'Meadow Mist Jersey',
        'category': 'Garment (Jersey)',
        'difficulty': 'Intermediate',
        'time': '12-15 hours',
        'yarn': 'Soft Organic Cotton (DK weight)',
      },
      {
        'title': 'Heirloom Baby Blanket',
        'category': 'Blanket',
        'difficulty': 'Beginner Friendly',
        'time': '8-10 hours',
        'yarn': 'Graceful Bamboo Blend',
      },
      {
        'title': 'Classic Cable Cardigan',
        'category': 'Garment (Sweater)',
        'difficulty': 'Advanced',
        'time': '20-25 hours',
        'yarn': 'Warm Alpaca/Wool Yarn',
      },
      {
        'title': 'Spring Rose Skirt',
        'category': 'Garment (Skirt)',
        'difficulty': 'Intermediate',
        'time': '15-18 hours',
        'yarn': 'Fine Linen Thread',
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Patterns & Projects',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        itemCount: patterns.length,
        itemBuilder: (context, index) {
          final pattern = patterns[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        pattern['category']!,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          pattern['difficulty']!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    pattern['title']!,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Recommended yarn: ${pattern['yarn']}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.hourglass_bottom,
                        size: 16,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Estimated time: ${pattern['time']}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.style),
                        SizedBox(width: 8),
                        Text('View Pattern & Steps'),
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
