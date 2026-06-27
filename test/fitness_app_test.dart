import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_antigravity/providers/fitness_app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FitnessAppState Tests', () {
    setUp(() {
      // Mock SharedPreferences
      SharedPreferences.setMockInitialValues({});
    });

    test('Initial State Setup', () {
      final state = FitnessAppState();
      expect(state.isAuthenticated, isFalse);
      expect(state.profile, isNull);
      expect(state.activeWorkout, isNull);
      expect(state.workoutHistory, isEmpty);
    });

    test('Register New User', () async {
      final state = FitnessAppState();
      final success = await state.register('Alex Mercer', 'alex.mercer@example.com', 'password');
      
      expect(success, isTrue);
      expect(state.isAuthenticated, isTrue);
      expect(state.profile, isNotNull);
      expect(state.profile!.name, equals('Alex Mercer'));
      expect(state.profile!.email, equals('alex.mercer@example.com'));
      expect(state.profile!.streakDays, equals(0));
      expect(state.profile!.totalWorkouts, equals(0));
    });

    test('Double Register Fails', () async {
      final state = FitnessAppState();
      await state.register('Alex Mercer', 'alex.mercer@example.com', 'password');
      final success = await state.register('Alex Mercer 2', 'alex.mercer@example.com', 'pwd');
      
      expect(success, isFalse);
    });

    test('Login Success & Failure', () async {
      final state = FitnessAppState();
      await state.register('Alex Mercer', 'alex.mercer@example.com', 'password');
      await state.logout();
      
      expect(state.isAuthenticated, isFalse);
      
      // Incorrect password login
      var loginSuccess = await state.login('alex.mercer@example.com', 'wrongpassword');
      expect(loginSuccess, isFalse);
      expect(state.isAuthenticated, isFalse);

      // Correct login
      loginSuccess = await state.login('alex.mercer@example.com', 'password');
      expect(loginSuccess, isTrue);
      expect(state.isAuthenticated, isTrue);
      expect(state.profile!.name, equals('Alex Mercer'));
    });

    test('Start and Finish Workout updates metrics and PRs', () async {
      final state = FitnessAppState();
      await state.register('Alex Mercer', 'alex.mercer@example.com', 'password');
      
      expect(state.profile!.totalWorkouts, equals(0));
      expect(state.profile!.prs, isEmpty);

      // Start Leg Day
      final template = state.workoutTemplates.first; // Leg Day
      state.startWorkout(template);
      
      expect(state.activeWorkout, isNotNull);
      expect(state.activeWorkout!.name, equals('Leg Day'));
      
      // Complete set and set LBS/Reps
      final exercise = state.activeWorkout!.exercises.first; // Barbell Squat
      state.updateSetValues(exercise, 0, 250.0, 10);
      state.toggleSetCompletion(exercise, 0);

      // Finish workout
      await state.finishWorkout();
      
      expect(state.activeWorkout, isNull);
      expect(state.workoutHistory.length, equals(1));
      expect(state.workoutHistory.first.name, equals('Leg Day'));
      expect(state.profile!.totalWorkouts, equals(1));
      
      // Verify PR updated
      expect(state.profile!.prs['Barbell Squat'], equals(250.0));
    });

    test('Booking classes and category filters', () async {
      final state = FitnessAppState();
      await state.register('Alex Mercer', 'alex.mercer@example.com', 'password');

      expect(state.classSchedules, isNotEmpty);
      final testClass = state.classSchedules.first;
      expect(testClass.isBooked, isFalse);

      // Book class
      await state.toggleClassBooking(testClass.id);
      expect(state.classSchedules.first.isBooked, isTrue);

      // Cancel booking
      await state.toggleClassBooking(testClass.id);
      expect(state.classSchedules.first.isBooked, isFalse);
    });
  });
}
