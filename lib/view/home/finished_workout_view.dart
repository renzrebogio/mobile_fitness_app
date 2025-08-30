import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart'; // Import Firebase Realtime Database
import '../../common widget/round_button.dart';
import '../../common/color_extension.dart';
import '../main_tab/main_tab_view.dart'; // Import your MainTabView here

class FinishedWorkoutView extends StatefulWidget {
  const FinishedWorkoutView({super.key});

  @override
  State<FinishedWorkoutView> createState() => _FinishedWorkoutViewState();
}

class _FinishedWorkoutViewState extends State<FinishedWorkoutView> {
  final DatabaseReference _database = FirebaseDatabase.instance.ref(); // Firebase reference

  Future<void> _addCaloriesBurned() async {
    final calorieBurnedRef = _database.child('Calories Burned');

    // Retrieve the current value of "Calories Burned"
    final snapshot = await calorieBurnedRef.get();
    if (snapshot.exists) {
      final currentCalories = snapshot.value as int? ?? 0;

      // Add 320 to the current value
      final updatedCalories = currentCalories + 320;

      // Update the database
      await calorieBurnedRef.set(updatedCalories);

      // Check if the widget is still mounted before showing the SnackBar
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("320 calories burned added to your records!")),
        );
      }
    } else {
      // If no data exists, initialize it with 320
      await calorieBurnedRef.set(320);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Calories burned initialized with 320!")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Image.asset(
                "assets/img/complete_workout.png",
                height: media.width * 0.8,
                fit: BoxFit.fitHeight,
              ),
              const SizedBox(height: 20),
              Text(
                "Congratulations, you have finished your workout",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Tcolor.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Exercise is king and nutrition is queen. Combine the two and you will have a kingdom",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Tcolor.gray,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "-Jack Lalanne",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Tcolor.gray,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              RoundButton(
                title: "Back To Home",
                onPressed: () async {
                  await _addCaloriesBurned(); // Add 320 calories burned
                  // Navigate to MainTabView
                  if (mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainTabView(),
                      ),
                      (route) => false, // Removes all previous routes
                    );
                  }
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
