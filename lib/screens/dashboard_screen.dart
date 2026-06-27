import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_app_state.dart';
import '../models/models.dart';

class DashboardScreen extends StatelessWidget {
  final Function(Workout) onStartWorkout;
  final Function(int) onNavigateToTab;

  const DashboardScreen({
    super.key,
    required this.onStartWorkout,
    required this.onNavigateToTab,
  });

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FitnessAppState>(context);
    final theme = Theme.of(context);
    final profile = state.profile;

    // Calculate today's / weekly calories
    final int baseKcal = 1800; // Seed baseline
    final int activeWorkoutKcal = state.workoutHistory
        .where((w) => w.isCompleted)
        .fold(0, (sum, w) => sum + w.caloriesBurned);
    final int totalKcal = baseKcal + activeWorkoutKcal;
    final int weeklyGoal = 3200;
    final double pctGoal = math.min(1.0, totalKcal / weeklyGoal);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background.withOpacity(0.6),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Icon(
          Icons.fitness_center_rounded,
          color: theme.colorScheme.primary,
        ),
        title: Text(
          'NEXT LEVEL',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w900,
            color: theme.colorScheme.primary,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_outlined,
              color: theme.colorScheme.primary,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications.')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
          top: 8.0,
          bottom: 100.0, // Space for floating glass bottom navigation
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Greeting
            Text(
              'Ready for your next level, ${profile?.name ?? 'Alex'}?',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 26),
            ),
            const SizedBox(height: 4),
            Text(
              'Your weekly performance is looking strong. Keep pushing.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),

            // Bento Grid: Calories + Minutes
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 600) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildCaloriesRingCard(
                          theme,
                          totalKcal,
                          pctGoal,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: _buildMinutesBarChartCard(
                          theme,
                          state.workoutHistory,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildCaloriesRingCard(theme, totalKcal, pctGoal),
                      const SizedBox(height: 16),
                      _buildMinutesBarChartCard(theme, state.workoutHistory),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 24),

            // "Up Next" Workout Card
            Text(
              'Up Next',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 12),
            _buildUpcomingWorkoutCard(context, theme, state),
            const SizedBox(height: 24),

            // Recent Activities
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to workouts history tab
                    onNavigateToTab(1);
                  },
                  child: Text(
                    'View All',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildRecentActivityList(theme, state.workoutHistory),
          ],
        ),
      ),
    );
  }

  Widget _buildCaloriesRingCard(
    ThemeData theme,
    int totalKcal,
    double pctGoal,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Calories Burned',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Icon(
                  Icons.local_fire_department_rounded,
                  color: theme.colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Custom circular progress ring
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 140,
                  height: 140,
                  child: CircularProgressIndicator(
                    value: pctGoal,
                    strokeWidth: 10,
                    backgroundColor: Colors.white.withOpacity(0.05),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.primary,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$totalKcal',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 28,
                      ),
                    ),
                    Text('kcal', style: theme.textTheme.labelSmall),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '${(pctGoal * 100).toInt()}% of weekly goal',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinutesBarChartCard(ThemeData theme, List<Workout> history) {
    // Determine active workout minutes per day
    // Mock minutes first, add completed workouts logic
    int monMin = 40;
    int tueMin = 60;
    int wedMin = 20;
    int thuMin = 85;
    int friMin = 0;
    int satMin = 0;
    int sunMin = 0;

    for (var w in history) {
      if (w.isCompleted) {
        if (w.dateStr.toLowerCase().contains("yesterday")) {
          wedMin += w.durationMinutes;
        } else if (w.dateStr.toLowerCase().contains("today")) {
          thuMin += w.durationMinutes;
        } else if (w.dateStr.toLowerCase().contains("mon")) {
          monMin += w.durationMinutes;
        } else if (w.dateStr.toLowerCase().contains("sun")) {
          sunMin += w.durationMinutes;
        }
      }
    }

    final maxVal = [
      monMin,
      tueMin,
      wedMin,
      thuMin,
      friMin,
      satMin,
      sunMin,
    ].reduce((curr, next) => curr > next ? curr : next).toDouble();
    final double chartMax = maxVal > 0 ? maxVal + 15 : 100;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Workout Minutes',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Icon(Icons.timer_outlined, color: theme.colorScheme.primary),
              ],
            ),
            const SizedBox(height: 24),
            // Bar graph
            SizedBox(
              height: 140,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildBar(theme, 'M', monMin, chartMax),
                  _buildBar(theme, 'T', tueMin, chartMax),
                  _buildBar(theme, 'W', wedMin, chartMax),
                  _buildBar(theme, 'T', thuMin, chartMax, highlight: true),
                  _buildBar(theme, 'F', friMin, chartMax),
                  _buildBar(theme, 'S', satMin, chartMax),
                  _buildBar(theme, 'S', sunMin, chartMax),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBar(
    ThemeData theme,
    String label,
    int value,
    double max, {
    bool highlight = false,
  }) {
    final double pct = value / max;
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (value > 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                '$value',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  color: highlight
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          Container(
            height: math.max(6.0, 100 * pct),
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            decoration: BoxDecoration(
              color: highlight
                  ? theme.colorScheme.primary
                  : theme.colorScheme.primary.withOpacity(0.3),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4.0),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              color: highlight
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingWorkoutCard(
    BuildContext context,
    ThemeData theme,
    FitnessAppState state,
  ) {
    final Workout template =
        state.workoutTemplates.first; // Suggest Leg Day or Full Body Shred

    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        image: const DecorationImage(
          image: NetworkImage(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuD4qzbtqyaHMf4g9eEo2RW5YkTUZRtSogL8IO67XnYEpvYjFwmS2HrL6rIaUg0axb9ywi9tjtBHHr0lNR8vRJO_xkixS6FQPlK1Wrd_kvgH_LPdzwdKmAfF9bDu8pKp5tJZzNWTELvn4dRLu1I2WHJeONye4uO_Wv_pOIymCxw4fMVS4jO_R9naRUoQWdW8pYV19Ymm2fKJHzFDUoXsCeRZFdX3ZfUeYmLVoXYyxvEGpq8yMY8npvV2_Q',
          ),
          fit: BoxFit.cover,
          opacity: 0.35,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(
            colors: [
              Colors.black,
              Colors.black.withOpacity(0.8),
              Colors.transparent,
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    template.category,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${template.durationMinutes} Min',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              template.name,
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
            ),
            Text(
              'High-intensity intervals to push your limits.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => onStartWorkout(template),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text(
                'START WORKOUT',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivityList(ThemeData theme, List<Workout> history) {
    if (history.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Text(
              'No workouts completed yet.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    }

    // Limit to 3 items on dashboard
    final items = history.take(3).toList();

    return Column(
      children: items.map((w) {
        IconData leadingIcon = Icons.fitness_center_rounded;
        if (w.category.toLowerCase().contains("run") ||
            w.category.toLowerCase().contains("cardio")) {
          leadingIcon = Icons.directions_run_rounded;
        } else if (w.category.toLowerCase().contains("swim")) {
          leadingIcon = Icons.pool_rounded;
        }

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.surfaceContainerHighest,
                ),
                child: Icon(leadingIcon, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(w.name, style: theme.textTheme.labelLarge),
                    Text(
                      '${w.dateStr} • ${w.durationMinutes} Min',
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${w.caloriesBurned}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('kcal', style: theme.textTheme.labelSmall),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
