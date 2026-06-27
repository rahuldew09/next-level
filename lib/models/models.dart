class UserProfile {
  String name;
  String email;
  String membershipType; // Basic, Pro, Elite
  int streakDays;
  int totalWorkouts;
  Map<String, double> prs; // e.g. {"Bench Press": 225.0, "Squat": 315.0}

  UserProfile({
    required this.name,
    required this.email,
    required this.membershipType,
    required this.streakDays,
    required this.totalWorkouts,
    required this.prs,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'membershipType': membershipType,
        'streakDays': streakDays,
        'totalWorkouts': totalWorkouts,
        'prs': prs,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    // Safely cast dynamic PRs map to Map<String, double>
    final Map<String, dynamic> rawPrs = json['prs'] ?? {};
    final Map<String, double> parsedPrs = {};
    rawPrs.forEach((key, value) {
      parsedPrs[key] = (value as num).toDouble();
    });

    return UserProfile(
      name: json['name'] ?? 'Alex Mercer',
      email: json['email'] ?? 'alex.mercer@example.com',
      membershipType: json['membershipType'] ?? 'Pro',
      streakDays: json['streakDays'] ?? 14,
      totalWorkouts: json['totalWorkouts'] ?? 342,
      prs: parsedPrs,
    );
  }
}

class ExerciseSet {
  final int setNumber;
  double? weight;
  int? reps;
  bool isCompleted;

  ExerciseSet({
    required this.setNumber,
    this.weight,
    this.reps,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() => {
        'setNumber': setNumber,
        'weight': weight,
        'reps': reps,
        'isCompleted': isCompleted,
      };

  factory ExerciseSet.fromJson(Map<String, dynamic> json) {
    return ExerciseSet(
      setNumber: json['setNumber'] ?? 1,
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
      reps: json['reps'],
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}

class Exercise {
  String name;
  int targetSets;
  int targetReps;
  List<ExerciseSet> sets;

  Exercise({
    required this.name,
    required this.targetSets,
    required this.targetReps,
    required this.sets,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'targetSets': targetSets,
        'targetReps': targetReps,
        'sets': sets.map((s) => s.toJson()).toList(),
      };

  factory Exercise.fromJson(Map<String, dynamic> json) {
    var rawSets = json['sets'] as List? ?? [];
    return Exercise(
      name: json['name'] ?? '',
      targetSets: json['targetSets'] ?? 3,
      targetReps: json['targetReps'] ?? 10,
      sets: rawSets.map((s) => ExerciseSet.fromJson(s)).toList(),
    );
  }
}

class Workout {
  String name;
  String category; // Strength, HIIT, Yoga, Cardio, etc.
  String difficulty; // Beginner, Intermediate, Advanced
  int durationMinutes;
  List<Exercise> exercises;
  bool isCompleted;
  int caloriesBurned;
  String dateStr; // e.g. "Yesterday", "Mon", "Today", or "2026-06-25"

  Workout({
    required this.name,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
    required this.exercises,
    this.isCompleted = false,
    required this.caloriesBurned,
    required this.dateStr,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'category': category,
        'difficulty': difficulty,
        'durationMinutes': durationMinutes,
        'exercises': exercises.map((e) => e.toJson()).toList(),
        'isCompleted': isCompleted,
        'caloriesBurned': caloriesBurned,
        'dateStr': dateStr,
      };

  factory Workout.fromJson(Map<String, dynamic> json) {
    var rawExercises = json['exercises'] as List? ?? [];
    return Workout(
      name: json['name'] ?? '',
      category: json['category'] ?? 'Strength',
      difficulty: json['difficulty'] ?? 'Intermediate',
      durationMinutes: json['durationMinutes'] ?? 0,
      exercises: rawExercises.map((e) => Exercise.fromJson(e)).toList(),
      isCompleted: json['isCompleted'] ?? false,
      caloriesBurned: json['caloriesBurned'] ?? 0,
      dateStr: json['dateStr'] ?? 'Today',
    );
  }
}

class ClassSchedule {
  final String id;
  final String name;
  final String trainerName;
  final int durationMinutes;
  final String timeStr; // e.g. "06:00"
  final String periodStr; // e.g. "AM" or "PM"
  final String category; // HIIT, Yoga, Strength, Cardio
  final String imageUrl;
  bool isBooked;
  final String dayOfWeek; // Monday, Tuesday, etc.

  ClassSchedule({
    required this.id,
    required this.name,
    required this.trainerName,
    required this.durationMinutes,
    required this.timeStr,
    required this.periodStr,
    required this.category,
    required this.imageUrl,
    this.isBooked = false,
    required this.dayOfWeek,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'trainerName': trainerName,
        'durationMinutes': durationMinutes,
        'timeStr': timeStr,
        'periodStr': periodStr,
        'category': category,
        'imageUrl': imageUrl,
        'isBooked': isBooked,
        'dayOfWeek': dayOfWeek,
      };

  factory ClassSchedule.fromJson(Map<String, dynamic> json) {
    return ClassSchedule(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      trainerName: json['trainerName'] ?? '',
      durationMinutes: json['durationMinutes'] ?? 45,
      timeStr: json['timeStr'] ?? '06:00',
      periodStr: json['periodStr'] ?? 'AM',
      category: json['category'] ?? 'HIIT',
      imageUrl: json['imageUrl'] ?? '',
      isBooked: json['isBooked'] ?? false,
      dayOfWeek: json['dayOfWeek'] ?? 'Monday',
    );
  }
}
