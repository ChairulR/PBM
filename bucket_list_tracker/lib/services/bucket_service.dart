import 'package:hive/hive.dart';
import '../models/bucket_item_model.dart';

class BucketService {
  static const String _boxName = 'bucket_items';

  Box<BucketItemModel> _getBox() => Hive.box<BucketItemModel>(_boxName);

  Box<BucketItemModel> getBox() => Hive.box<BucketItemModel>(_boxName);

  List<BucketItemModel> getAllItems() {
    return _getBox().values.toList()..sort((a, b) {
      // Sort by priority (high to low), then by created date
      if (a.status == b.status) {
        if (a.priority == b.priority) {
          return b.createdAt.compareTo(a.createdAt);
        }
        return b.priority.compareTo(a.priority);
      }
      // Completed items at bottom
      if (a.status == BucketStatus.completed) return 1;
      if (b.status == BucketStatus.completed) return -1;
      return 0;
    });
  }

  List<BucketItemModel> getItemsByStatus(BucketStatus status) {
    return _getBox().values.where((item) => item.status == status).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  List<BucketItemModel> getItemsByCategory(BucketCategory category) {
    return _getBox().values.where((item) => item.category == category).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addItem(BucketItemModel item) async {
    await _getBox().put(item.id, item);
  }

  Future<void> updateItem(BucketItemModel item) async {
    await item.save();
  }

  Future<void> deleteItem(String id) async {
    await _getBox().delete(id);
  }

  BucketItemModel? getItemById(String id) {
    return _getBox().get(id);
  }

  int getTotalItems() {
    return _getBox().length;
  }

  int getCompletedCount() {
    return _getBox().values
        .where((item) => item.status == BucketStatus.completed)
        .length;
  }

  int getInProgressCount() {
    return _getBox().values
        .where((item) => item.status == BucketStatus.inProgress)
        .length;
  }

  double getCompletionPercentage() {
    final total = getTotalItems();
    if (total == 0) return 0;
    return (getCompletedCount() / total) * 100;
  }
}
