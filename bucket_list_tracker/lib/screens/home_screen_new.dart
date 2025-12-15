import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/bucket_item_model.dart';
import '../services/bucket_service.dart';
import 'add_item_screen.dart';
import 'item_detail_screen.dart';

class HomeScreenNew extends StatefulWidget {
  const HomeScreenNew({super.key});

  @override
  State<HomeScreenNew> createState() => _HomeScreenNewState();
}

class _HomeScreenNewState extends State<HomeScreenNew> {
  final BucketService _bucketService = BucketService();
  BucketStatus? _filterStatus;

  void _addItem() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );
    if (result == true) {
      setState(() {});
    }
  }

  void _viewItem(BucketItemModel item) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ItemDetailScreen(item: item)),
    );
  }

  List<BucketItemModel> _getFilteredItems() {
    var items = _bucketService.getAllItems();
    if (_filterStatus != null) {
      items = items.where((item) => item.status == _filterStatus).toList();
    }
    return items;
  }

  Widget _buildFilterChip(String label, bool isSelected, {Color? color}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (label == 'all') {
            _filterStatus = null;
          } else if (label == 'active') {
            _filterStatus = BucketStatus.inProgress;
          } else if (label == 'completed') {
            _filterStatus = BucketStatus.completed;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : (color ?? Colors.white10),
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? const Color(0xFF667EEA) : Colors.white70,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _bucketService.getBox().listenable(),
      builder: (context, Box<BucketItemModel> box, _) {
        final items = _getFilteredItems();
        final totalItems = _bucketService.getTotalItems();
        final completedCount = _bucketService.getCompletedCount();

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          appBar: AppBar(
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                ),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bucket List',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  '$completedCount of $totalItems completed',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            centerTitle: false,
            elevation: 0,
            toolbarHeight: 80,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(50),
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    _buildFilterChip('all', _filterStatus == null),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'active',
                      _filterStatus == BucketStatus.inProgress,
                      color: Colors.white24,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      'completed',
                      _filterStatus == BucketStatus.completed,
                      color: Colors.white24,
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: totalItems == 0
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.checklist_rounded,
                        size: 64,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No buckets yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap + to add your first bucket!',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        elevation: 2,
                        shadowColor: Colors.black.withOpacity(0.08),
                        child: InkWell(
                          onTap: () => _viewItem(item),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: _getStatusColor(item.status),
                                  width: 4,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      // Category badge
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getCategoryColor(
                                            item.category,
                                          ).withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          item.getCategoryName(),
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: _getCategoryColor(
                                              item.category,
                                            ),
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      // Priority stars
                                      Row(
                                        children: List.generate(
                                          item.priority,
                                          (index) => const Icon(
                                            Icons.star,
                                            size: 14,
                                            color: Color(0xFFFFA726),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2C3E50),
                                      height: 1.3,
                                    ),
                                  ),
                                  if (item.description != null &&
                                      item.description!.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      item.description!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade600,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      if (item.subTasks.isNotEmpty) ...[
                                        Expanded(
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                            child: LinearProgressIndicator(
                                              value:
                                                  item.getProgressPercentage() /
                                                  100,
                                              minHeight: 6,
                                              backgroundColor:
                                                  Colors.grey.shade200,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    _getStatusColor(
                                                      item.status,
                                                    ),
                                                  ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          '${item.getCompletedSubTasksCount()}/${item.subTasks.length}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      ] else
                                        Text(
                                          _getStatusText(item.status),
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: _getStatusColor(item.status),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
          floatingActionButton: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF667EEA).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: FloatingActionButton(
              onPressed: _addItem,
              backgroundColor: Colors.transparent,
              elevation: 0,
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),
        );
      },
    );
  }

  Color _getStatusColor(BucketStatus status) {
    switch (status) {
      case BucketStatus.completed:
        return const Color(0xFF4CAF50);
      case BucketStatus.inProgress:
        return const Color(0xFF2196F3);
      case BucketStatus.notStarted:
        return const Color(0xFF9E9E9E);
    }
  }

  String _getStatusText(BucketStatus status) {
    switch (status) {
      case BucketStatus.completed:
        return 'Completed';
      case BucketStatus.inProgress:
        return 'In Progress';
      case BucketStatus.notStarted:
        return 'Not Started';
    }
  }

  Color _getCategoryColor(BucketCategory category) {
    switch (category) {
      case BucketCategory.travel:
        return const Color(0xFF2196F3);
      case BucketCategory.adventure:
        return const Color(0xFFFF9800);
      case BucketCategory.skill:
        return const Color(0xFF9C27B0);
      case BucketCategory.career:
        return const Color(0xFF3F51B5);
      case BucketCategory.relationship:
        return const Color(0xFFE91E63);
      case BucketCategory.health:
        return const Color(0xFF4CAF50);
      case BucketCategory.creativity:
        return const Color(0xFFFF5722);
      case BucketCategory.other:
        return const Color(0xFF607D8B);
    }
  }
}
