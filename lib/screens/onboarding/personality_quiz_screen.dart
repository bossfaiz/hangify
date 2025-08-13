import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hangify/config/theme.dart';

enum UserPersonality {
  planner,
  wildcard,
  socialite,
  adventurer,
  homebody,
  foodie,
}

class PersonalityQuizScreen extends StatefulWidget {
  const PersonalityQuizScreen({super.key});

  @override
  State<PersonalityQuizScreen> createState() => _PersonalityQuizScreenState();
}

class _PersonalityQuizScreenState extends State<PersonalityQuizScreen> {
  UserPersonality? _selectedPersonality;
  int _currentQuestionIndex = 0;

  final List<QuizQuestion> _questions = [
    QuizQuestion(
      question: "How do you usually plan your weekends?",
      options: [
        "I plan everything weeks in advance 📅",
        "I go with the flow and see what happens 🌊",
        "I wait for friends to suggest something 👥",
        "I love trying new and exciting activities 🚀",
        "I prefer cozy activities at home 🏠",
        "I plan around trying new restaurants 🍕",
      ],
      personalities: [
        UserPersonality.planner,
        UserPersonality.wildcard,
        UserPersonality.socialite,
        UserPersonality.adventurer,
        UserPersonality.homebody,
        UserPersonality.foodie,
      ],
    ),
    QuizQuestion(
      question: "What's your ideal hangout activity?",
      options: [
        "Organized game nights with clear rules 🎲",
        "Spontaneous adventures and surprises 🎭",
        "Large group gatherings and parties 🎉",
        "Outdoor activities and exploration 🏔️",
        "Movie marathons and board games 🎬",
        "Food tours and cooking together 👨‍🍳",
      ],
      personalities: [
        UserPersonality.planner,
        UserPersonality.wildcard,
        UserPersonality.socialite,
        UserPersonality.adventurer,
        UserPersonality.homebody,
        UserPersonality.foodie,
      ],
    ),
    QuizQuestion(
      question: "How do you handle last-minute changes?",
      options: [
        "I prefer sticking to the original plan 📋",
        "I adapt quickly and find alternatives 🔄",
        "I'm flexible as long as we're together 🤝",
        "I see it as an opportunity for adventure 🌟",
        "I like having a backup plan ready 🛡️",
        "I'm open to trying something new 🆕",
      ],
      personalities: [
        UserPersonality.planner,
        UserPersonality.wildcard,
        UserPersonality.socialite,
        UserPersonality.adventurer,
        UserPersonality.homebody,
        UserPersonality.foodie,
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.secondaryColor.withOpacity(0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Progress indicator
                LinearProgressIndicator(
                  value: (_currentQuestionIndex + 1) / _questions.length,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppTheme.primaryColor,
                  ),
                ),

                const SizedBox(height: 24),

                // Question counter
                Text(
                  "Question ${_currentQuestionIndex + 1} of ${_questions.length}",
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),

                const SizedBox(height: 32),

                // Question
                Text(
                  _questions[_currentQuestionIndex].question,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // Options
                Expanded(
                  child: ListView.builder(
                    itemCount: _questions[_currentQuestionIndex].options.length,
                    itemBuilder: (context, index) {
                      final option =
                          _questions[_currentQuestionIndex].options[index];
                      final personality =
                          _questions[_currentQuestionIndex]
                              .personalities[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _selectedPersonality = personality;
                            });
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color:
                                  _selectedPersonality == personality
                                      ? AppTheme.primaryColor.withOpacity(0.1)
                                      : Colors.white,
                              border: Border.all(
                                color:
                                    _selectedPersonality == personality
                                        ? AppTheme.primaryColor
                                        : Colors.grey[300]!,
                                width:
                                    _selectedPersonality == personality ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          _selectedPersonality == personality
                                              ? AppTheme.primaryColor
                                              : Colors.black87,
                                    ),
                                  ),
                                ),
                                if (_selectedPersonality == personality)
                                  Icon(
                                    Icons.check_circle,
                                    color: AppTheme.primaryColor,
                                    size: 24,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Navigation buttons
                Row(
                  children: [
                    if (_currentQuestionIndex > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _currentQuestionIndex--;
                              _selectedPersonality = null;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Previous'),
                        ),
                      ),

                    if (_currentQuestionIndex > 0) const SizedBox(width: 16),

                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed:
                            _selectedPersonality == null
                                ? null
                                : () {
                                  if (_currentQuestionIndex <
                                      _questions.length - 1) {
                                    setState(() {
                                      _currentQuestionIndex++;
                                      _selectedPersonality = null;
                                    });
                                  } else {
                                    // Quiz completed, navigate to next screen
                                    context.push('/availability-setup');
                                  }
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          _currentQuestionIndex < _questions.length - 1
                              ? 'Next'
                              : 'Complete Quiz',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final List<UserPersonality> personalities;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.personalities,
  });
}
