import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../db/database_helper.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../utils/constants.dart';
import '../widgets/custom_cursor.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final QuizCategory category;
  const QuizScreen({Key? key, required this.category}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<List<Question>> _questionsFuture;
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedOptionIndex;

  @override
  void initState() {
    super.initState();
    _questionsFuture = DatabaseHelper.instance.getQuestions(widget.category.id!);
  }

  void _answerQuestion(int index) {
    if (_answered) return;

    setState(() {
      _answered = true;
      _selectedOptionIndex = index;
      if (index == _questions[_currentIndex].correctOptionIndex) {
        _score++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentIndex < _questions.length - 1) {
        setState(() {
          _currentIndex++;
          _answered = false;
          _selectedOptionIndex = null;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              score: _score,
              totalQuestions: _questions.length,
              category: widget.category,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: const BackButton(color: Colors.white),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(widget.category.name, style: AppTextStyles.heading2),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.surfaceGradient,
        ),
        child: SafeArea(
          child: FutureBuilder<List<Question>>(
            future: _questionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasData && _questions.isEmpty) {
                _questions = snapshot.data!;
              }
              if (_questions.isEmpty) {
                return const Center(child: Text("No questions found!", style: TextStyle(color: Colors.white)));
              }

              final question = _questions[_currentIndex];
              final List<dynamic> options = jsonDecode(question.options);

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    // Progress Bar
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: LinearPercentIndicator(
                        lineHeight: 12.0,
                        percent: (_currentIndex + 1) / _questions.length,
                        backgroundColor: Colors.transparent,
                        progressColor: AppColors.primary,
                        barRadius: const Radius.circular(10),
                        padding: EdgeInsets.zero,
                        animation: true,
                        animationDuration: 500,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${_currentIndex + 1}/${_questions.length}',
                          style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                        ),
                        Container(
                           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                           decoration: BoxDecoration(
                             color: AppColors.primary.withOpacity(0.2),
                             borderRadius: BorderRadius.circular(10),
                           ),
                           child: Text(
                             'Score: $_score',
                             style: AppTextStyles.body.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                           ),
                        )
                      ],
                    ),
                    const SizedBox(height: 40),
                    
                    // Question Text
                    Container(
                      padding: const EdgeInsets.all(20),
                       decoration: BoxDecoration(
                        color: AppColors.surface.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.05)),
                      ),
                      child: Text(
                        question.questionText,
                        style: AppTextStyles.heading2.copyWith(height: 1.3),
                      ),
                    ),
                    const SizedBox(height: 30),
                    
                    // Options
                    Expanded(
                      child: ListView.separated(
                        itemCount: options.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          Color optionColor = AppColors.surface;
                          Color borderColor = Colors.white.withOpacity(0.1);
                          IconData? icon;
                          
                          if (_answered) {
                            if (index == question.correctOptionIndex) {
                              optionColor = AppColors.success.withOpacity(0.2);
                              borderColor = AppColors.success;
                              icon = Icons.check_circle;
                            } else if (index == _selectedOptionIndex) {
                              optionColor = AppColors.error.withOpacity(0.2);
                              borderColor = AppColors.error;
                              icon = Icons.cancel;
                            }
                          } else if (_selectedOptionIndex == index) {
                            optionColor = AppColors.primary.withOpacity(0.2);
                            borderColor = AppColors.primary;
                          }

                          return GameInteractable(
                            onTap: () => _answerQuestion(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              decoration: BoxDecoration(
                                color: optionColor,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  if (!_answered && _selectedOptionIndex != index)
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 5,
                                    offset: const Offset(0, 4),
                                  )
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withOpacity(0.1),
                                      border: Border.all(color: borderColor.withOpacity(0.5)),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index), // A, B, C, D
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Text(
                                      options[index],
                                      style: AppTextStyles.body.copyWith(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                 if (icon != null) 
                                   Icon(icon, color: index == question.correctOptionIndex ? AppColors.success : AppColors.error),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  ),
);
  }
}
