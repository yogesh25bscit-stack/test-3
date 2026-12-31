class CustomResponseTask {
  final String id;
  final String title;
  final String note;
  bool isDone;

  CustomResponseTask({
    required this.id,
    required this.title,
    this.note = '',
    this.isDone = false,
  });
}

class ResponseChecklistStore {
  ResponseChecklistStore._();

  static final ResponseChecklistStore instance = ResponseChecklistStore._();

  final Set<int> completedDefaultSteps = {};
  final List<CustomResponseTask> customTasks = [];

  void toggleDefaultStep(int stepNumber, bool done) {
    if (done) {
      completedDefaultSteps.add(stepNumber);
    } else {
      completedDefaultSteps.remove(stepNumber);
    }
  }

  void addCustomTask(String title, {String note = ''}) {
    customTasks.add(
      CustomResponseTask(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        note: note.trim(),
      ),
    );
  }

  void toggleCustomTask(String id, bool done) {
    final index = customTasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      customTasks[index].isDone = done;
    }
  }

  void removeCustomTask(String id) {
    customTasks.removeWhere((t) => t.id == id);
  }

  void resetAll() {
    completedDefaultSteps.clear();
    for (final task in customTasks) {
      task.isDone = false;
    }
  }
}
