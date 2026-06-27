import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_app_state.dart';
import '../models/models.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String _selectedDay = "Tue"; // Default to Tue like mock
  String _selectedCategoryFilter = "All"; // All, Strength, HIIT, Yoga, Cardio

  final Map<String, String> _dayToFullDay = {
    "Mon": "Monday",
    "Tue": "Tuesday",
    "Wed": "Wednesday",
    "Thu": "Thursday",
    "Fri": "Friday",
    "Sat": "Saturday",
    "Sun": "Sunday",
  };

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FitnessAppState>(context);
    final theme = Theme.of(context);

    // List of calendar days with dates (matching mock strip)
    final calendarDays = [
      {"label": "Mon", "date": "12"},
      {"label": "Tue", "date": "13"},
      {"label": "Wed", "date": "14"},
      {"label": "Thu", "date": "15"},
      {"label": "Fri", "date": "16"},
      {"label": "Sat", "date": "17"},
      {"label": "Sun", "date": "18"},
    ];

    // Filter classes by day and category
    final filteredClasses = state.classSchedules.where((c) {
      final matchesDay = c.dayOfWeek == _selectedDay;
      final matchesCategory =
          _selectedCategoryFilter == "All" ||
          c.category == _selectedCategoryFilter;
      return matchesDay && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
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
        backgroundColor: theme.colorScheme.background.withOpacity(0.6),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
          top: 12.0,
          bottom: 100.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title & Filter button row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'This Week',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 26,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Select a day to view classes',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => _showFilterDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.surfaceVariant,
                    foregroundColor: theme.colorScheme.onSurface,
                    side: BorderSide(color: Colors.white.withOpacity(0.1)),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.filter_list, size: 16),
                  label: Text(
                    _selectedCategoryFilter == "All"
                        ? 'Filters'
                        : _selectedCategoryFilter,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Horizontal Calendar Strip
            SizedBox(
              height: 90,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: calendarDays.length,
                itemBuilder: (ctx, index) {
                  final day = calendarDays[index];
                  final isSelected = day["label"] == _selectedDay;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDay = day["label"]!;
                      });
                    },
                    child: Container(
                      width: 72,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.surfaceContainerHighest
                            : theme.colorScheme.surfaceVariant.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.primary.withOpacity(0.5)
                              : Colors.white.withOpacity(0.08),
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withOpacity(
                                    0.15,
                                  ),
                                  blurRadius: 12,
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSelected)
                            Container(
                              width: 6,
                              height: 6,
                              margin: const EdgeInsets.only(bottom: 4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          Text(
                            day["label"]!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            day["date"]!,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontSize: 22,
                              color: isSelected
                                  ? Colors.white
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Filter status summary
            if (_selectedCategoryFilter != "All")
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    Text(
                      'Filtered by: $_selectedCategoryFilter',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _selectedCategoryFilter = "All";
                        });
                      },
                      child: const Icon(
                        Icons.cancel,
                        size: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

            // Class Cards List
            if (filteredClasses.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.calendar_month_outlined,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant.withOpacity(
                            0.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No classes scheduled for this day.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Column(
                children: filteredClasses.map((item) {
                  return _buildClassCard(context, theme, state, item);
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassCard(
    BuildContext context,
    ThemeData theme,
    FitnessAppState state,
    ClassSchedule item,
  ) {
    return Container(
      height: 180,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        image: DecorationImage(
          image: NetworkImage(item.imageUrl),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.background,
              theme.colorScheme.background.withOpacity(0.7),
              Colors.transparent,
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Left block: time info
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.timeStr,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: 26,
                    color: theme.colorScheme.primary,
                  ),
                ),
                Text(
                  item.periodStr,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            const VerticalDivider(color: Colors.white10, width: 1),
            const SizedBox(width: 16),

            // Middle block: details and action
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.category,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${item.durationMinutes} Min',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.name,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 18,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.trainerName,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Right block: Action Button
            ElevatedButton(
              onPressed: () {
                state.toggleClassBooking(item.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      item.isBooked
                          ? 'Booking Cancelled!'
                          : 'Class Booked Successfully!',
                    ),
                    backgroundColor: item.isBooked
                        ? theme.colorScheme.error
                        : theme.colorScheme.primary,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: item.isBooked
                    ? Colors.green.withOpacity(0.2)
                    : theme.colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (item.isBooked) ...[
                    const Icon(Icons.check, size: 14, color: Colors.green),
                    const SizedBox(width: 4),
                    const Text(
                      'Booked',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ] else ...[
                    const Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Filter Classes'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ["All", "Strength", "HIIT", "Yoga", "Cardio"].map((cat) {
            return ListTile(
              title: Text(cat),
              trailing: _selectedCategoryFilter == cat
                  ? Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
              onTap: () {
                setState(() {
                  _selectedCategoryFilter = cat;
                });
                Navigator.of(ctx).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
