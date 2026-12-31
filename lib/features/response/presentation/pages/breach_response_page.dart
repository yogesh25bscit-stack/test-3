import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/cyber_card.dart';
import '../../../../core/widgets/security_badge.dart';
import '../../data/response_checklist_store.dart';
import '../../domain/entities/response_step.dart';

class BreachResponsePage extends StatefulWidget {
  const BreachResponsePage({super.key});

  @override
  State<BreachResponsePage> createState() => _BreachResponsePageState();
}

class _BreachResponsePageState extends State<BreachResponsePage> {
  final ResponseChecklistStore _store = ResponseChecklistStore.instance;

  int get _totalCount =>
      ResponseStep.steps.length + _store.customTasks.length;

  int get _doneCount =>
      _store.completedDefaultSteps.length +
      _store.customTasks.where((t) => t.isDone).length;

  double get _progress => _totalCount == 0 ? 0 : _doneCount / _totalCount;

  Future<void> _showAddTaskDialog() async {
    final titleController = TextEditingController();
    final noteController = TextEditingController();

    final created = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.navySurface,
          title: const Text(
            'Add Custom Task',
            style: TextStyle(color: AppTheme.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Task title (e.g. Call bank)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Optional note',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  Navigator.of(context).pop(true);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (created == true) {
      setState(() {
        _store.addCustomTask(
          titleController.text,
          note: noteController.text,
        );
      });
    }

    titleController.dispose();
    noteController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Breach Response'),
        actions: [
          IconButton(
            onPressed: _doneCount == 0
                ? null
                : () => setState(() => _store.resetAll()),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reset progress',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.lightBlue,
        foregroundColor: AppTheme.navyDark,
        onPressed: _showAddTaskDialog,
        icon: const Icon(Icons.add_task_rounded),
        label: const Text('Custom Task'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            CyberCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SecurityBadge(
                        label: 'SAVED CHECKLIST',
                        type: SecurityBadgeType.info,
                      ),
                      Text(
                        '$_doneCount / $_totalCount done',
                        style: const TextStyle(
                          color: AppTheme.lightBlueSoft,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Respond to a Personal Breach',
                    style: TextStyle(
                      color: AppTheme.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Check off each step or add your own recovery tasks. Progress is saved automatically.',
                    style: TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 8,
                      backgroundColor: AppTheme.navyDark,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.lightBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...ResponseStep.steps.map((step) {
              final isDone =
                  _store.completedDefaultSteps.contains(step.stepNumber);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: CyberCard(
                  onTap: () => setState(
                    () => _store.toggleDefaultStep(step.stepNumber, !isDone),
                  ),
                  borderColor: isDone
                      ? AppTheme.safeGreen.withOpacity(0.5)
                      : AppTheme.lightBlue.withOpacity(0.2),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: isDone,
                        activeColor: AppTheme.safeGreen,
                        onChanged: (value) => setState(
                          () => _store.toggleDefaultStep(
                            step.stepNumber,
                            value ?? false,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${step.stepNumber}. ${step.title}',
                                    style: TextStyle(
                                      color: AppTheme.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      decoration: isDone
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                ),
                                SecurityBadge(
                                  label: step.timeframe,
                                  type: isDone
                                      ? SecurityBadgeType.safe
                                      : SecurityBadgeType.warning,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              step.description,
                              style: const TextStyle(
                                color: AppTheme.textMuted,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            if (_store.customTasks.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                'Custom Tasks',
                style: TextStyle(
                  color: AppTheme.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ..._store.customTasks.map((task) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CyberCard(
                    onTap: () => setState(
                      () => _store.toggleCustomTask(task.id, !task.isDone),
                    ),
                    borderColor: task.isDone
                        ? AppTheme.safeGreen.withOpacity(0.5)
                        : AppTheme.lightBlue.withOpacity(0.2),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Checkbox(
                          value: task.isDone,
                          activeColor: AppTheme.safeGreen,
                          onChanged: (value) => setState(
                            () => _store.toggleCustomTask(
                              task.id,
                              value ?? false,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                style: TextStyle(
                                  color: AppTheme.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              if (task.note.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  task.note,
                                  style: const TextStyle(
                                    color: AppTheme.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(
                            () => _store.removeCustomTask(task.id),
                          ),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: AppTheme.criticalRed,
                          ),
                          tooltip: 'Remove task',
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
