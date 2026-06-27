import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FitnessAppState>(context);
    final theme = Theme.of(context);
    final profile = state.profile;

    if (profile == null) {
      return const Scaffold(body: Center(child: Text('Not Authenticated')));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'PROFILE',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w900,
            color: theme.colorScheme.primary,
          ),
        ),
        backgroundColor: theme.colorScheme.background.withOpacity(0.6),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _showPreferencesDialog(context, state),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 12.0, bottom: 100.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header Section with Glow
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Decorative glow
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.colorScheme.primary.withOpacity(0.08),
                    ),
                  ),
                  Column(
                    children: [
                      // Portrait
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.primary, width: 2.0),
                          image: const DecorationImage(
                            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBLUe2lBG-03RkqK1YcUvLmHHS6WF2LcX04P43iXWNtKkk7mhmjA56dMmi9bv6AXMaTXkQory2M8cWPXGYezWs5ex312WGp4IejcnUTRSoJAYQYJGt4ufyhwrzt_-AMgKhl_Ch3tlM2A-BDjBcFBZNk4OfW0MZHrHPPMNoX4GaryU_yohCM9M8HaidcYfzajI1hCgehbZsrxjgksRlN0ROdFgkhY3iNIXO68bzLamrDo_gDQguvSP90dQ'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      // Name & Email
                      Text(
                        profile.name,
                        style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
                      ),
                      Text(
                        profile.email,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Membership badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star_rounded, color: theme.colorScheme.primary, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '${profile.membershipType} Member',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: OutlinedButton.icon(
                onPressed: () => _showEditProfileDialog(context, state, profile.name),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withOpacity(0.1)),
                ),
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit Profile'),
              ),
            ),
            const SizedBox(height: 28),

            // Stats Bento Grid
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'WORKOUTS',
                              style: theme.textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${profile.totalWorkouts}',
                              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 26),
                            ),
                          ],
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: theme.colorScheme.background,
                          ),
                          child: Icon(Icons.local_fire_department_rounded, color: theme.colorScheme.primary),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('STREAK', style: theme.textTheme.labelSmall),
                            Icon(Icons.bolt, color: theme.colorScheme.primary, size: 18),
                          ],
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '${profile.streakDays} ',
                                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
                              ),
                              TextSpan(
                                text: 'Days',
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('PRS', style: theme.textTheme.labelSmall),
                            Icon(Icons.emoji_events_outlined, color: theme.colorScheme.primary, size: 18),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${profile.prs.length}',
                          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // PRs Details section
            if (profile.prs.isNotEmpty) ...[
              Text(
                'Personal Records (PRs)',
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: profile.prs.entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(entry.key, style: theme.textTheme.bodyMedium),
                          Text(
                            '${entry.value.toInt()} lbs',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Account Settings List
            Text(
              'Account Settings',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: Column(
                children: [
                  _buildSettingItem(
                    theme,
                    icon: Icons.manage_accounts_outlined,
                    title: 'Personal Information',
                    subtitle: 'Update name, email, and phone',
                    onTap: () => _showEditProfileDialog(context, state, profile.name),
                  ),
                  const Divider(color: Colors.white10, height: 1),
                  _buildSettingItem(
                    theme,
                    icon: Icons.credit_card_outlined,
                    title: 'Subscription',
                    subtitle: 'Manage your membership tier',
                    onTap: () => _showSubscriptionDialog(context, state, profile.membershipType),
                  ),
                  const Divider(color: Colors.white10, height: 1),
                  _buildSettingItem(
                    theme,
                    icon: Icons.tune_outlined,
                    title: 'Preferences',
                    subtitle: 'Units, language, and theme',
                    onTap: () => _showPreferencesDialog(context, state),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Log Out Button
            ElevatedButton(
              onPressed: () {
                state.logout();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out successfully.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.error.withOpacity(0.1),
                foregroundColor: theme.colorScheme.error,
                side: BorderSide(color: theme.colorScheme.error.withOpacity(0.2)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_outlined),
                  SizedBox(width: 8),
                  Text('LOG OUT', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colorScheme.background,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.labelLarge),
                  Text(subtitle, style: theme.textTheme.labelSmall),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, FitnessAppState state, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Personal Info'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Full Name',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                state.updateProfileName(newName);
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showSubscriptionDialog(BuildContext context, FitnessAppState state, String currentTier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Manage Subscription'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ["Basic", "Pro", "Elite"].map((tier) {
            return ListTile(
              title: Text('$tier Tier'),
              trailing: currentTier == tier ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary) : null,
              onTap: () {
                state.updateSubscription(tier);
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Subscription upgraded to $tier!'), backgroundColor: Theme.of(context).colorScheme.primary),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showPreferencesDialog(BuildContext context, FitnessAppState state) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Preferences'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Theme: Dark Mode First (Active)'),
            SizedBox(height: 8),
            Text('Weight Units: LBS (Active)'),
            SizedBox(height: 8),
            Text('Language: English'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
        ],
      ),
    );
  }
}
