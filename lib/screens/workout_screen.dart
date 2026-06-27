import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_app_state.dart';
import '../models/models.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FitnessAppState>(context);
    final theme = Theme.of(context);
    final activeWorkout = state.activeWorkout;

    if (activeWorkout == null) {
      return _buildTemplateSelection(context, theme, state);
    } else {
      return _buildWorkoutLogger(context, theme, state, activeWorkout);
    }
  }

  Widget _buildTemplateSelection(BuildContext context, ThemeData theme, FitnessAppState state) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'WORKOUTS',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w900,
            color: theme.colorScheme.primary,
          ),
        ),
        backgroundColor: theme.colorScheme.background.withOpacity(0.6),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 12.0, bottom: 100.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select a Workout Routine',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              'Choose a pre-configured training routine or modify it during execution.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            
            // Loop through templates
            Column(
              children: state.workoutTemplates.map((template) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.08)),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Banner area with dummy design
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              theme.colorScheme.primary.withOpacity(0.2),
                              theme.colorScheme.surfaceVariant,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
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
                                  template.name,
                                  style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    _buildChip(theme, template.difficulty),
                                    const SizedBox(width: 8),
                                    _buildChip(theme, template.category),
                                    const SizedBox(width: 8),
                                    _buildChip(theme, '${template.durationMinutes}m'),
                                  ],
                                )
                              ],
                            ),
                            Icon(
                              Icons.fitness_center,
                              size: 40,
                              color: theme.colorScheme.primary.withOpacity(0.6),
                            ),
                          ],
                        ),
                      ),
                      
                      // Exercises summary list
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Exercises included:',
                              style: theme.textTheme.labelLarge?.copyWith(fontSize: 12),
                            ),
                            const SizedBox(height: 8),
                            Column(
                              children: template.exercises.map((e) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '• ${e.name}',
                                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 14),
                                    ),
                                    Text(
                                      '${e.targetSets} sets x ${e.targetReps} reps',
                                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 12),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => state.startWorkout(template),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.colorScheme.primary,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 44),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'START WORKOUT',
                                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: Colors.white),
      ),
    );
  }

  Widget _buildWorkoutLogger(BuildContext context, ThemeData theme, FitnessAppState state, Workout workout) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'LOG WORKOUT',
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
          TextButton(
            onPressed: () {
              // Confirm cancel
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Cancel Workout?'),
                  content: const Text('Are you sure you want to discard this workout? Current progress will be lost.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('No'),
                    ),
                    TextButton(
                      onPressed: () {
                        state.cancelWorkout();
                        Navigator.of(ctx).pop();
                      },
                      child: Text('Discard', style: TextStyle(color: theme.colorScheme.primary)),
                    ),
                  ],
                ),
              );
            },
            child: Text(
              'Cancel',
              style: TextStyle(color: theme.colorScheme.primary),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0, bottom: 180.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Timer & Header Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primary.withOpacity(0.1),
                        theme.colorScheme.surfaceVariant,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Custom running timer
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.05)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.timer_outlined, color: theme.colorScheme.primary, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              state.activeWorkoutTimeFormatted,
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontSize: 20,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        workout.name.toUpperCase(),
                        style: theme.textTheme.headlineLarge?.copyWith(fontSize: 24, fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildChip(theme, workout.difficulty),
                          const SizedBox(width: 8),
                          _buildChip(theme, workout.category),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Exercise Cards list
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: workout.exercises.length,
                  itemBuilder: (ctx, idx) {
                    final exercise = workout.exercises[idx];
                    return _buildExerciseCard(context, theme, state, exercise);
                  },
                ),
                const SizedBox(height: 16),

                // Add Exercise Button
                OutlinedButton.icon(
                  onPressed: () => _showAddExerciseDialog(context, state),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.primary,
                    side: BorderSide(color: theme.colorScheme.primary.withOpacity(0.4)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('ADD EXERCISE', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          
          // Finish floating button overlay
          Positioned(
            bottom: 96,
            left: 16,
            right: 16,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(0.2),
                    blurRadius: 24,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: () async {
                  await state.finishWorkout();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Workout Logged! Stats & PRs updated.'),
                        backgroundColor: theme.colorScheme.primary,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.done_all),
                label: const Text(
                  'FINISH WORKOUT',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(BuildContext context, ThemeData theme, FitnessAppState state, Exercise exercise) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exercise.name,
                        style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
                      ),
                      Text(
                        'Target: ${exercise.targetSets} Sets x ${exercise.targetReps} Reps',
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.grey),
                  onPressed: () {
                    state.deleteExerciseFromActive(exercise);
                  },
                )
              ],
            ),
            const Divider(color: Colors.white10),
            const SizedBox(height: 8),
            
            // Sets Table headers
            Row(
              children: [
                Expanded(flex: 1, child: Center(child: Text('Set', style: theme.textTheme.labelSmall))),
                Expanded(flex: 2, child: Center(child: Text('LBS', style: theme.textTheme.labelSmall))),
                Expanded(flex: 2, child: Center(child: Text('Reps', style: theme.textTheme.labelSmall))),
                Expanded(flex: 1, child: Center(child: Text('Done', style: theme.textTheme.labelSmall))),
              ],
            ),
            const SizedBox(height: 8),

            // Set inputs
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: exercise.sets.length,
              itemBuilder: (ctx, setIdx) {
                final set = exercise.sets[setIdx];
                final isDone = set.isCompleted;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(
                    color: isDone 
                        ? theme.colorScheme.primary.withOpacity(0.08) 
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isDone 
                          ? theme.colorScheme.primary.withOpacity(0.3) 
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Set number
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            '${set.setNumber}',
                            style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      
                      // Weight input
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: SizedBox(
                            height: 40,
                            child: TextFormField(
                              initialValue: set.weight != null && set.weight! > 0 ? '${set.weight!.toInt()}' : '',
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                              decoration: InputDecoration(
                                hintText: '--',
                                contentPadding: EdgeInsets.zero,
                                fillColor: theme.colorScheme.surfaceContainerHigh,
                              ),
                              onChanged: (val) {
                                final w = double.tryParse(val);
                                state.updateSetValues(exercise, setIdx, w, null);
                              },
                            ),
                          ),
                        ),
                      ),

                      // Reps input
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: SizedBox(
                            height: 40,
                            child: TextFormField(
                              initialValue: set.reps != null && set.reps! > 0 ? '${set.reps}' : '',
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                              decoration: InputDecoration(
                                hintText: '--',
                                contentPadding: EdgeInsets.zero,
                                fillColor: theme.colorScheme.surfaceContainerHigh,
                              ),
                              onChanged: (val) {
                                final r = int.tryParse(val);
                                state.updateSetValues(exercise, setIdx, null, r);
                              },
                            ),
                          ),
                        ),
                      ),

                      // Checkbox
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: InkWell(
                            onTap: () {
                              state.toggleSetCompletion(exercise, setIdx);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: isDone ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: isDone
                                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                                  : const SizedBox(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),

            // Add Set button
            TextButton.icon(
              onPressed: () {
                state.addSetToExercise(exercise);
              },
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.onSurfaceVariant,
              ),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('ADD SET', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddExerciseDialog(BuildContext context, FitnessAppState state) {
    final nameController = TextEditingController();
    final setsController = TextEditingController(text: '3');
    final repsController = TextEditingController(text: '10');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Exercise'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Exercise Name',
                hintText: 'e.g. Bench Press',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: setsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Sets',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: repsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Target Reps',
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final name = nameController.text.trim();
              final sets = int.tryParse(setsController.text) ?? 3;
              final reps = int.tryParse(repsController.text) ?? 10;
              if (name.isNotEmpty) {
                state.addExerciseToActive(name, sets, reps);
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
