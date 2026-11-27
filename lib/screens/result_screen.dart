import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/category.dart';
import '../utils/constants.dart';
import 'home_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  final int score;
  final int totalQuestions;
  final QuizCategory category;

  const ResultScreen({
    Key? key,
    required this.score,
    required this.totalQuestions,
    required this.category,
  }) : super(key: key);

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  Future<void> _saveResult() async {
    await DatabaseHelper.instance.saveResult(widget.category.id!, widget.score, widget.totalQuestions);
  }

  @override
  Widget build(BuildContext context) {
    final percentage = (widget.score / widget.totalQuestions) * 100;
    String message = '';
    Color color = Colors.white;

    if (percentage >= 80) {
      message = 'Excellent!';
      color = Colors.green;
    } else if (percentage >= 50) {
      message = 'Good Job!';
      color = Colors.orange;
    } else {
      message = 'Keep Trying!';
      color = Colors.red;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 40,
                      spreadRadius: 10,
                    )
                  ],
                ),
                child: Center(
                  child: Text(
                    '${percentage.toInt()}%',
                    style: AppTextStyles.heading1.copyWith(fontSize: 40, color: color),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(message, style: AppTextStyles.heading1.copyWith(color: color)),
              const SizedBox(height: 10),
              Text(
                'You scored ${widget.score} out of ${widget.totalQuestions}',
                style: AppTextStyles.body.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 60),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => QuizScreen(category: widget.category)),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text('Retry Quiz', style: AppTextStyles.button.copyWith(color: Colors.black)),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text('Go Home', style: AppTextStyles.button),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
