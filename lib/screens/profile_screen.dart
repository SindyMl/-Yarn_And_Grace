import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = Provider.of<AppState>(context);
    final progress = appState.userProgress;

    final completedCount = progress?.completedStitches.length ?? 0;
    final savedCount = progress?.savedPatterns.length ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Profile',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // User Avatar and Name
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text(
                      'S',
                      style: theme.textTheme.displayLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontSize: 48,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sister Sarah',
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Member since Oct 2025',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Profile Sections
            _buildSectionHeader(context, 'App Settings'),
            const SizedBox(height: 12),

            // Dark Mode Toggle Switch
            Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: SwitchListTile(
                title: Text(
                  'Dark Mode',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Gentle mahogany tones for evening crafting',
                  style: theme.textTheme.bodySmall,
                ),
                value: appState.themeMode == ThemeMode.dark,
                activeThumbColor: theme.colorScheme.primary,
                onChanged: (bool val) {
                  appState.toggleThemeMode();
                },
              ),
            ),

            // Left-Handed Mode Toggle Switch
            Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: SwitchListTile(
                title: Text(
                  'Left-Handed Mode',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'Mirror all step-by-step crochet diagrams',
                  style: theme.textTheme.bodySmall,
                ),
                value: appState.leftHandedMode,
                activeThumbColor: theme.colorScheme.primary,
                onChanged: (bool val) {
                  appState.toggleLeftHandedMode();
                },
              ),
            ),

            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Your Crafting Journey'),
            const SizedBox(height: 12),

            _buildStatCard(context, 'Total Stitches Learned', '$completedCount Stitches'),
            _buildStatCard(context, 'Patterns In Progress', '$savedCount Projects'),
            _buildStatCard(context, 'Offline Media Count', '4 files cached'),

            const SizedBox(height: 32),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Log Out'),
            ),
            const SizedBox(height: 12),
            Text(
              'Yarn & Grace v1.0.0',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(
          label,
          style: theme.textTheme.bodyMedium,
        ),
        trailing: Text(
          value,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
