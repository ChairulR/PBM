import 'package:hive/hive.dart';

part 'sub_task_model.g.dart';

@HiveType(typeId: 3)
class SubTaskModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool isCompleted;

  @HiveField(3)
  DateTime? completedAt;

  SubTaskModel({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.completedAt,
  });

  void toggle() {
    isCompleted = !isCompleted;
    completedAt = isCompleted ? DateTime.now() : null;
  }
}
