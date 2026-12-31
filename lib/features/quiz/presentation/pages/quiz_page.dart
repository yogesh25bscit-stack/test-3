import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../data/quiz_results_store.dart';
import '../../domain/entities/quiz_question.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final QuizResultsStore _store = QuizResultsStore.instance;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  List<QuizQuestion> get _questions => QuizQuestion.questions;

  void _submitAnswer() {
    if (_selectedOption == null) return;
    if (_selectedOption == _questions[_currentIndex].correctIndex) {
      _score++;
    }

    if (_currentIndex == _questions.length - 1) {
      _store.saveAttempt(_score, _questions.length);
      setState(() => _finished = true);
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cybersecurity Quiz'),
      ),
      body: SafeArea(
        child: _finished ? _buildResultView() : _buildQuizView(),
      ),
    );
  }

  Widget _buildQuizView() {
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SecurityBadge(
                label: 'Q ${_currentIndex + 1} / ${_questions.length}',
                type: SecurityBadgeType.info,
              ),
              Text(
                'Score: $_score',
                style: const TextStyle(
                  color: AppTheme.lightBlueSoft,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: AppTheme.navySurface,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.lightBlue),
            ),
          ),
          const SizedBox(height: 20),
          CyberCard(
            padding: const EdgeInsets.all(18),
            child: Text(
              question.question,
              style: const TextStyle(
                color: AppTheme.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(question.options.length, (index) {
            final isSelected = _selectedOption == index;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CyberCard(
                onTap: () => setState(() => _selectedOption = index),
                borderColor: isSelected
                    ? AppTheme.lightBlue
                    : AppTheme.lightBlue.withOpacity(0.18),
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(
                      isSelected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: isSelected
                          ? AppTheme.lightBlue
                          : AppTheme.textMuted,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        question.options[index],
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedOption == null ? null : _submitAnswer,
              child: Text(
                _currentIndex == _questions.length - 1
                    ? 'Finish & Save Result'
                    : 'Next Question',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView() {
    final pct =
        _questions.isEmpty ? 0 : ((_score / _questions.length) * 100).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CyberCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: AppTheme.lightBlue,
                size: 54,
              ),
              const SizedBox(height: 12),
              Text(
                '$_score / ${_questions.length} ($pct%)',
                style: const TextStyle(
                  color: AppTheme.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              SecurityBadge(
                label: pct >= 75
                    ? 'EXCELLENT'
                    : pct >= 50
                        ? 'GOOD PROGRESS'
                        : 'KEEP PRACTICING',
                type: pct >= 75
                    ? SecurityBadgeType.safe
                    : pct >= 50
                        ? SecurityBadgeType.info
                        : SecurityBadgeType.warning,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _restartQuiz,
                  child: const Text('Retake Quiz'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Saved Results History',
          style: TextStyle(
            color: AppTheme.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        ..._store.history.map(
          (attempt) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CyberCard(
              padding: const EdgeInsets.all(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Score: ${attempt.score}/${attempt.total}',
                    style: const TextStyle(
                      color: AppTheme.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SecurityBadge(
                    label: '${attempt.percentage}%',
                    type: attempt.percentage >= 75
                        ? SecurityBadgeType.safe
                        : SecurityBadgeType.info,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
