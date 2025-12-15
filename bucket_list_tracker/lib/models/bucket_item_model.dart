import 'package:hive/hive.dart';
import 'sub_task_model.dart';

part 'bucket_item_model.g.dart';

@HiveType(typeId: 0)
enum BucketStatus {
  @HiveField(0)
  notStarted,
  @HiveField(1)
  inProgress,
  @HiveField(2)
  completed,
}

@HiveType(typeId: 1)
enum BucketCategory {
  @HiveField(0)
  travel,
  @HiveField(1)
  adventure,
  @HiveField(2)
  skill,
  @HiveField(3)
  career,
  @HiveField(4)
  relationship,
  @HiveField(5)
  health,
  @HiveField(6)
  creativity,
  @HiveField(7)
  other,
}

@HiveType(typeId: 2)
class BucketItemModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  BucketCategory category;

  @HiveField(4)
  BucketStatus status;

  @HiveField(5)
  DateTime createdAt;

  @HiveField(6)
  DateTime? completedAt;

  @HiveField(7)
  List<String> photos; // Base64 encoded or file paths

  @HiveField(8)
  int priority; // 1-5, 5 being highest

  @HiveField(9)
  String? targetDate; // Optional target date as string

  @HiveField(10)
  List<SubTaskModel> subTasks; // Sub-tasks for this bucket item

  BucketItemModel({
    required this.id,
    required this.title,
    this.description,
    required this.category,
    required this.status,
    required this.createdAt,
    this.completedAt,
    List<String>? photos,
    this.priority = 3,
    this.targetDate,
    List<SubTaskModel>? subTasks,
  }) : photos = photos ?? [],
       subTasks = subTasks ?? [];

  double getProgressPercentage() {
    if (subTasks.isEmpty) return 0;
    final completedCount = subTasks.where((task) => task.isCompleted).length;
    return (completedCount / subTasks.length) * 100;
  }

  int getCompletedSubTasksCount() {
    return subTasks.where((task) => task.isCompleted).length;
  }

  String getCategoryEmoji() {
    switch (category) {
      case BucketCategory.travel:
        return '✈️';
      case BucketCategory.adventure:
        return '🏔️';
      case BucketCategory.skill:
        return '🎯';
      case BucketCategory.career:
        return '💼';
      case BucketCategory.relationship:
        return '❤️';
      case BucketCategory.health:
        return '💪';
      case BucketCategory.creativity:
        return '🎨';
      case BucketCategory.other:
        return '⭐';
    }
  }

  String getCategoryName() {
    switch (category) {
      case BucketCategory.travel:
        return 'Travel';
      case BucketCategory.adventure:
        return 'Adventure';
      case BucketCategory.skill:
        return 'Skill';
      case BucketCategory.career:
        return 'Career';
      case BucketCategory.relationship:
        return 'Relationship';
      case BucketCategory.health:
        return 'Health';
      case BucketCategory.creativity:
        return 'Creativity';
      case BucketCategory.other:
        return 'Other';
    }
  }

  String getStatusName() {
    switch (status) {
      case BucketStatus.notStarted:
        return 'Not Started';
      case BucketStatus.inProgress:
        return 'In Progress';
      case BucketStatus.completed:
        return 'Completed';
    }
  }
}
