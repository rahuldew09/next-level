import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class FitnessAppState extends ChangeNotifier {
  UserProfile? _profile;
  bool _isAuthenticated = false;
  
  // Active Workout
  Workout? _activeWorkout;
  Timer? _workoutTimer;
  int _activeWorkoutSeconds = 0;

  // History and Booking Lists
  List<Workout> _workoutHistory = [];
  List<ClassSchedule> _classSchedules = [];
  
  // Registration database in SharedPreferences: email -> json string containing {name, password}
  Map<String, String> _userAuthDb = {};

  UserProfile? get profile => _profile;
  bool get isAuthenticated => _isAuthenticated;
  Workout? get activeWorkout => _activeWorkout;
  int get activeWorkoutSeconds => _activeWorkoutSeconds;
  List<Workout> get workoutHistory => _workoutHistory;
  List<ClassSchedule> get classSchedules => _classSchedules;

  String get activeWorkoutTimeFormatted {
    final m = (_activeWorkoutSeconds / 60).floor();
    final s = _activeWorkoutSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  // Pre-configured templates
  final List<Workout> workoutTemplates = [
    Workout(
      name: "Leg Day",
      category: "Strength",
      difficulty: "Advanced",
      durationMinutes: 45,
      caloriesBurned: 450,
      dateStr: "Today",
      exercises: [
        Exercise(
          name: "Barbell Squat",
          targetSets: 4,
          targetReps: 10,
          sets: [
            ExerciseSet(setNumber: 1, weight: 225, reps: 10, isCompleted: true),
            ExerciseSet(setNumber: 2, weight: 245, reps: 8, isCompleted: false),
            ExerciseSet(setNumber: 3, weight: 245, reps: 8, isCompleted: false),
          ],
        ),
        Exercise(
          name: "Romanian Deadlift",
          targetSets: 3,
          targetReps: 12,
          sets: [
            ExerciseSet(setNumber: 1, weight: 185, reps: 12, isCompleted: false),
            ExerciseSet(setNumber: 2, weight: 185, reps: 12, isCompleted: false),
          ],
        ),
      ],
    ),
    Workout(
      name: "Full Body Shred",
      category: "HIIT",
      difficulty: "Intermediate",
      durationMinutes: 45,
      caloriesBurned: 400,
      dateStr: "Today",
      exercises: [
        Exercise(
          name: "Kettlebell Swings",
          targetSets: 3,
          targetReps: 15,
          sets: [
            ExerciseSet(setNumber: 1, weight: 35, reps: 15, isCompleted: false),
            ExerciseSet(setNumber: 2, weight: 35, reps: 15, isCompleted: false),
          ],
        ),
        Exercise(
          name: "Burpees",
          targetSets: 3,
          targetReps: 12,
          sets: [
            ExerciseSet(setNumber: 1, weight: 0, reps: 12, isCompleted: false),
            ExerciseSet(setNumber: 2, weight: 0, reps: 12, isCompleted: false),
          ],
        ),
      ],
    ),
    Workout(
      name: "Upper Body Power",
      category: "Strength",
      difficulty: "Intermediate",
      durationMinutes: 60,
      caloriesBurned: 480,
      dateStr: "Today",
      exercises: [
        Exercise(
          name: "Dumbbell Bench Press",
          targetSets: 4,
          targetReps: 10,
          sets: [
            ExerciseSet(setNumber: 1, weight: 65, reps: 10, isCompleted: false),
            ExerciseSet(setNumber: 2, weight: 70, reps: 8, isCompleted: false),
          ],
        ),
        Exercise(
          name: "Bent-Over Rows",
          targetSets: 3,
          targetReps: 10,
          sets: [
            ExerciseSet(setNumber: 1, weight: 135, reps: 10, isCompleted: false),
            ExerciseSet(setNumber: 2, weight: 135, reps: 10, isCompleted: false),
          ],
        ),
      ],
    ),
  ];

  FitnessAppState() {
    _loadState();
  }

  // Load from Shared Preferences
  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Auth database loading
    final rawAuthDb = prefs.getString('user_auth_db');
    if (rawAuthDb != null) {
      _userAuthDb = Map<String, String>.from(json.decode(rawAuthDb));
    } else {
      // Seed default user: alex.mercer@example.com -> {"name": "Alex Mercer", "password": "password"}
      _userAuthDb['alex.mercer@example.com'] = json.encode({
        'name': 'Alex Mercer',
        'password': 'password',
      });
      await prefs.setString('user_auth_db', json.encode(_userAuthDb));
    }

    // Auto-login session loading
    final currentEmail = prefs.getString('current_user_email');
    if (currentEmail != null && _userAuthDb.containsKey(currentEmail)) {
      final rawProfile = prefs.getString('user_profile_$currentEmail');
      if (rawProfile != null) {
        _profile = UserProfile.fromJson(json.decode(rawProfile));
      } else {
        _profile = UserProfile(
          name: json.decode(_userAuthDb[currentEmail]!)['name'] ?? 'Alex Mercer',
          email: currentEmail,
          membershipType: 'Pro',
          streakDays: 14,
          totalWorkouts: 342,
          prs: {'Barbell Squat': 245.0, 'Dumbbell Bench Press': 70.0, 'Romanian Deadlift': 185.0},
        );
      }
      _isAuthenticated = true;
    }

    // Load workout history
    final historyKey = currentEmail != null ? 'workout_history_$currentEmail' : 'workout_history_default';
    final rawHistory = prefs.getString(historyKey);
    if (rawHistory != null) {
      final List decoded = json.decode(rawHistory);
      _workoutHistory = decoded.map((w) => Workout.fromJson(w)).toList();
    } else {
      // Seed default history
      _workoutHistory = [
        Workout(
          name: "Upper Body Power",
          category: "Strength",
          difficulty: "Intermediate",
          durationMinutes: 60,
          caloriesBurned: 450,
          dateStr: "Yesterday",
          exercises: [],
          isCompleted: true,
        ),
        Workout(
          name: "Recovery Run",
          category: "Cardio",
          difficulty: "Beginner",
          durationMinutes: 30,
          caloriesBurned: 320,
          dateStr: "Mon",
          exercises: [],
          isCompleted: true,
        ),
        Workout(
          name: "Endurance Swim",
          category: "Cardio",
          difficulty: "Intermediate",
          durationMinutes: 45,
          caloriesBurned: 510,
          dateStr: "Sun",
          exercises: [],
          isCompleted: true,
        ),
      ];
      _saveHistory();
    }

    // Load class schedules
    final bookedKey = currentEmail != null ? 'booked_classes_$currentEmail' : 'booked_classes_default';
    final bookedIds = prefs.getStringList(bookedKey) ?? [];

    _initializeClasses(bookedIds);

    notifyListeners();
  }

  void _initializeClasses(List<String> bookedIds) {
    // Generate classes for Monday to Sunday
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    _classSchedules = [];
    
    // Seed standard classes repeating over the week
    for (var day in days) {
      _classSchedules.addAll([
        ClassSchedule(
          id: "hiit_rev_$day",
          name: "HIIT Revolution",
          trainerName: "Alex Mercer",
          durationMinutes: 45,
          timeStr: "06:00",
          periodStr: "AM",
          category: "HIIT",
          imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDlKNaSVUwqLxe07u9uY-qJ70U2rhlGSCwzinrg3GxqB6wlugXuawGzsyvTY0N3gyv8C41VmDrNqm-sJXwotGEIgZm99WKwUmfJ1-Ndk46xmOkdmuXyTbkifjljJLtrY1a2DmbOUC8pI7m09279wnDCa2_XMx30nyZk8UoyCZh1Sai1gOnpu7E3KkTt1CQQbMORdUIH1QmbTYydT3_t3pHePSGIJ1xSIN8gRswBHrhWFe_QfYbfIgH-rQ",
          isBooked: bookedIds.contains("hiit_rev_$day"),
          dayOfWeek: day,
        ),
        ClassSchedule(
          id: "power_yoga_$day",
          name: "Power Yoga",
          trainerName: "Sarah Jenkins",
          durationMinutes: 60,
          timeStr: "08:30",
          periodStr: "AM",
          category: "Yoga",
          imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuA5DdWRKeyCzWF0tUqbFGw1aA_UdEbF_t6MJ7mf7mNE_sGRCFOwj63TlGVSKCjlnqec4XgJ95GYPZXGMrmwujKMnEhN2fR4t6jS4BldkLcOakR2qiJabx0UpIPzi2ousg9MsDtYs-6JEK_DB3KSEJ2hpq6re3IAqsQpjOS-8SdEObncq0mRzK-dkyP_tjGKYjg0f_hwNjtFGdIREfuvJCDXCbhZiN-t4lGL3F_Sn0ezcPmVIpfM8owJ4w",
          isBooked: bookedIds.contains("power_yoga_$day"),
          dayOfWeek: day,
        ),
        ClassSchedule(
          id: "strength_elite_$day",
          name: "Strength Elite",
          trainerName: "Marcus Thorne",
          durationMinutes: 45,
          timeStr: "05:30",
          periodStr: "PM",
          category: "Strength",
          imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuAfSpPg7pBk1Z7n-En4Zjvb9paJLPSyZTYCcziRmi0-cWgsq_hi5OyW6XfHRwmuqzfpF6XX0VyTQ3lZBqPx4w9WsqTjY-6ikgoelMIKeJUDmCKc3WpjsIvZAVN0o7TOLjBmV3JKTv80ojt46O9fNmKW-SsnU64Hl8XMxNaFtW7BVfFcNMiuSPJpb01TiEPXqt5i1__mo3xPqTdGC5DPlx0E2ztY9Dm9a478vnRNysBhDeU5Bod_pH8Uzg",
          isBooked: bookedIds.contains("strength_elite_$day"),
          dayOfWeek: day,
        ),
        ClassSchedule(
          id: "cardio_core_$day",
          name: "Cardio Shred",
          trainerName: "Marcus Thorne",
          durationMinutes: 30,
          timeStr: "10:00",
          periodStr: "AM",
          category: "Cardio",
          imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuD4qzbtqyaHMf4g9eEo2RW5YkTUZRtSogL8IO67XnYEpvYjFwmS2HrL6rIaUg0axb9ywi9tjtBHHr0lNR8vRJO_xkixS6FQPlK1Wrd_kvgH_LPdzwdKmAfF9bDu8pKp5tJZzNWTELvn4dRLu1I2WHJeONye4uO_Wv_pOIymCxw4fMVS4jO_R9naRUoQWdW8pYV19Ymm2fKJHzFDUoXsCeRZFdX3ZfUeYmLVoXYyxvEGpq8yMY8npvV2_Q",
          isBooked: bookedIds.contains("cardio_core_$day"),
          dayOfWeek: day,
        ),
      ]);
    }
  }

  // Authentication logic
  Future<bool> register(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    if (_userAuthDb.containsKey(email)) {
      return false; // Email already registered
    }

    _userAuthDb[email] = json.encode({
      'name': name,
      'password': password,
    });
    await prefs.setString('user_auth_db', json.encode(_userAuthDb));

    // Create a new user profile
    _profile = UserProfile(
      name: name,
      email: email,
      membershipType: 'Basic', // Default to basic
      streakDays: 0,
      totalWorkouts: 0,
      prs: {},
    );
    _isAuthenticated = true;

    await prefs.setString('current_user_email', email);
    await _saveProfile();
    
    // Clear history and bookings for new user
    _workoutHistory = [];
    _saveHistory();
    _initializeClasses([]);
    await _saveBookedClasses();

    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    if (!_userAuthDb.containsKey(email)) {
      return false;
    }

    final Map credentials = json.decode(_userAuthDb[email]!);
    if (credentials['password'] != password) {
      return false;
    }

    // Load profile or create a default one
    final rawProfile = prefs.getString('user_profile_$email');
    if (rawProfile != null) {
      _profile = UserProfile.fromJson(json.decode(rawProfile));
    } else {
      _profile = UserProfile(
        name: credentials['name'] ?? 'Alex Mercer',
        email: email,
        membershipType: 'Pro',
        streakDays: 14,
        totalWorkouts: 342,
        prs: {'Barbell Squat': 245.0, 'Dumbbell Bench Press': 70.0, 'Romanian Deadlift': 185.0},
      );
      await _saveProfile();
    }

    _isAuthenticated = true;
    await prefs.setString('current_user_email', email);

    // Load user's history
    final historyKey = 'workout_history_$email';
    final rawHistory = prefs.getString(historyKey);
    if (rawHistory != null) {
      final List decoded = json.decode(rawHistory);
      _workoutHistory = decoded.map((w) => Workout.fromJson(w)).toList();
    } else {
      _workoutHistory = [];
    }

    // Load bookings
    final bookedKey = 'booked_classes_$email';
    final bookedIds = prefs.getStringList(bookedKey) ?? [];
    _initializeClasses(bookedIds);

    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    cancelWorkout(); // stop timer if any
    
    _isAuthenticated = false;
    _profile = null;
    _workoutHistory = [];
    await prefs.remove('current_user_email');
    notifyListeners();
  }

  Future<void> _saveProfile() async {
    if (_profile == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_profile_${_profile!.email}', json.encode(_profile!.toJson()));
  }

  Future<void> _saveHistory() async {
    final email = _profile?.email ?? 'default';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('workout_history_$email', json.encode(_workoutHistory.map((w) => w.toJson()).toList()));
  }

  Future<void> _saveBookedClasses() async {
    final email = _profile?.email ?? 'default';
    final prefs = await SharedPreferences.getInstance();
    final bookedIds = _classSchedules.where((c) => c.isBooked).map((c) => c.id).toList();
    await prefs.setStringList('booked_classes_$email', bookedIds);
  }

  void updateSubscription(String tier) {
    if (_profile != null) {
      _profile!.membershipType = tier;
      _saveProfile();
      notifyListeners();
    }
  }

  void updateProfileName(String name) {
    if (_profile != null) {
      _profile!.name = name;
      _saveProfile();
      notifyListeners();
    }
  }

  // Active Workout logic
  void startWorkout(Workout template) {
    // Clone template so edits don't mutate original
    final clonedExercises = template.exercises.map((e) {
      return Exercise(
        name: e.name,
        targetSets: e.targetSets,
        targetReps: e.targetReps,
        sets: e.sets.map((s) => ExerciseSet(
          setNumber: s.setNumber,
          weight: s.weight,
          reps: s.reps,
          isCompleted: false,
        )).toList(),
      );
    }).toList();

    _activeWorkout = Workout(
      name: template.name,
      category: template.category,
      difficulty: template.difficulty,
      durationMinutes: template.durationMinutes,
      exercises: clonedExercises,
      caloriesBurned: template.caloriesBurned,
      dateStr: "Today",
    );

    _activeWorkoutSeconds = 0;
    _workoutTimer?.cancel();
    _workoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _activeWorkoutSeconds++;
      notifyListeners();
    });

    notifyListeners();
  }

  void cancelWorkout() {
    _workoutTimer?.cancel();
    _workoutTimer = null;
    _activeWorkout = null;
    _activeWorkoutSeconds = 0;
    notifyListeners();
  }

  Future<void> finishWorkout() async {
    if (_activeWorkout == null) return;
    _workoutTimer?.cancel();
    _workoutTimer = null;

    final finishedWorkout = _activeWorkout!;
    finishedWorkout.isCompleted = true;
    
    // Save final actual duration (or at least round to minutes)
    final actualMinutes = (_activeWorkoutSeconds / 60).round();
    finishedWorkout.durationMinutes = actualMinutes > 0 ? actualMinutes : 1;

    // Calculate calories: e.g. 8 calories per minute + 20 per exercise set completed
    int completedSets = 0;
    for (var ex in finishedWorkout.exercises) {
      for (var s in ex.sets) {
        if (s.isCompleted) {
          completedSets++;
          
          // PR updates
          if (s.weight != null && s.weight! > 0) {
            final double currentPr = _profile?.prs[ex.name] ?? 0.0;
            if (s.weight! > currentPr) {
              _profile?.prs[ex.name] = s.weight!;
            }
          }
        }
      }
    }
    
    finishedWorkout.caloriesBurned = (finishedWorkout.durationMinutes * 8) + (completedSets * 15);
    finishedWorkout.dateStr = "Today";

    // Add to history
    _workoutHistory.insert(0, finishedWorkout);

    // Update Profile statistics
    if (_profile != null) {
      _profile!.totalWorkouts += 1;
      
      // Update streak: increment if the last workout wasn't today
      // For simplicity, we just add 1 to the streak
      _profile!.streakDays += 1;
      await _saveProfile();
    }

    _activeWorkout = null;
    _activeWorkoutSeconds = 0;

    await _saveHistory();
    notifyListeners();
  }

  // Active workout adjustments
  void toggleSetCompletion(Exercise exercise, int setIndex) {
    if (_activeWorkout == null) return;
    
    // Find exercise in active workout
    final activeExIndex = _activeWorkout!.exercises.indexOf(exercise);
    if (activeExIndex != -1) {
      final activeSet = _activeWorkout!.exercises[activeExIndex].sets[setIndex];
      activeSet.isCompleted = !activeSet.isCompleted;
      notifyListeners();
    }
  }

  void updateSetValues(Exercise exercise, int setIndex, double? weight, int? reps) {
    if (_activeWorkout == null) return;
    
    final activeExIndex = _activeWorkout!.exercises.indexOf(exercise);
    if (activeExIndex != -1) {
      final activeSet = _activeWorkout!.exercises[activeExIndex].sets[setIndex];
      if (weight != null) activeSet.weight = weight;
      if (reps != null) activeSet.reps = reps;
      notifyListeners();
    }
  }

  void addSetToExercise(Exercise exercise) {
    if (_activeWorkout == null) return;
    
    final activeExIndex = _activeWorkout!.exercises.indexOf(exercise);
    if (activeExIndex != -1) {
      final ex = _activeWorkout!.exercises[activeExIndex];
      final newSetNumber = ex.sets.length + 1;
      double? lastWeight;
      int? lastReps;
      if (ex.sets.isNotEmpty) {
        lastWeight = ex.sets.last.weight;
        lastReps = ex.sets.last.reps;
      }
      ex.sets.add(ExerciseSet(
        setNumber: newSetNumber,
        weight: lastWeight ?? 0.0,
        reps: lastReps ?? 10,
        isCompleted: false,
      ));
      notifyListeners();
    }
  }

  void addExerciseToActive(String name, int targetSets, int targetReps) {
    if (_activeWorkout == null) return;
    
    final newExercise = Exercise(
      name: name,
      targetSets: targetSets,
      targetReps: targetReps,
      sets: List.generate(targetSets, (index) => ExerciseSet(
        setNumber: index + 1,
        weight: 0.0,
        reps: targetReps,
        isCompleted: false,
      )),
    );

    _activeWorkout!.exercises.add(newExercise);
    notifyListeners();
  }

  void deleteExerciseFromActive(Exercise exercise) {
    if (_activeWorkout == null) return;
    _activeWorkout!.exercises.remove(exercise);
    notifyListeners();
  }

  // Class Booking logic
  Future<void> toggleClassBooking(String classId) async {
    final idx = _classSchedules.indexWhere((c) => c.id == classId);
    if (idx != -1) {
      _classSchedules[idx].isBooked = !_classSchedules[idx].isBooked;
      await _saveBookedClasses();
      notifyListeners();
    }
  }

  int getTodayCalories() {
    int total = 0;
    for (var w in _workoutHistory) {
      if (w.dateStr == "Today" && w.isCompleted) {
        total += w.caloriesBurned;
      }
    }
    return total;
  }
}
