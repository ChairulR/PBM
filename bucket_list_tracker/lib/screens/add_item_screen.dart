import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/bucket_item_model.dart';
import '../services/bucket_service.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final BucketService _bucketService = BucketService();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _customEmojiController = TextEditingController();
  final TextEditingController _customNameController = TextEditingController();

  BucketCategory _selectedCategory = BucketCategory.travel;
  int _priority = 3;
  String? _customCategoryEmoji;
  String? _customCategoryName;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _customEmojiController.dispose();
    _customNameController.dispose();
    super.dispose();
  }

  void _saveItem() {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Judul harus diisi!')));
      return;
    }

    final item = BucketItemModel(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      category: _selectedCategory,
      status: BucketStatus.notStarted,
      createdAt: DateTime.now(),
      priority: _priority,
    );

    _bucketService.addItem(item);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2C3E50)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Bucket',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Color(0xFF2C3E50),
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Color(0xFF5C6BC0)),
            onPressed: _saveItem,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Title*',
                    labelStyle: const TextStyle(color: Color(0xFF2C3E50)),
                    hintText: 'e.g., Travel to Japan',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                  ),
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 16),

                // Description
                TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description (Optional)',
                    labelStyle: const TextStyle(color: Color(0xFF2C3E50)),
                    hintText: 'Tell more about it...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                  ),
                  maxLines: 3,
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 24),

                // Category
                const Text(
                  'Category',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero,
                    itemCount:
                        BucketCategory.values.length +
                        (_customCategoryEmoji != null ? 1 : 0) +
                        1,
                    itemBuilder: (context, index) {
                      // Regular categories
                      if (index < BucketCategory.values.length) {
                        final category = BucketCategory.values[index];
                        final isSelected =
                            _selectedCategory == category &&
                            _customCategoryEmoji == null;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(_getCategoryName(category)),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = category;
                                _customCategoryEmoji = null;
                                _customCategoryName = null;
                              });
                            },
                          ),
                        );
                      }

                      // Custom category chip
                      if (index == BucketCategory.values.length &&
                          _customCategoryEmoji != null &&
                          _customCategoryName != null) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(_customCategoryName!),
                            selected: true,
                            onSelected: (selected) {},
                          ),
                        );
                      }

                      // Add button
                      return GestureDetector(
                        onTap: _showAddCategoryDialog,
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          height: 32,
                          width: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5C6BC0).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Color(0xFF5C6BC0),
                            size: 20,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // Priority
                const Text(
                  'Priority',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: _priority.toDouble(),
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: _priority.toString(),
                        onChanged: (value) {
                          setState(() {
                            _priority = value.toInt();
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < _priority ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _getPriorityDescription(_priority),
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddCategoryDialog() {
    _customEmojiController.clear();
    _customNameController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Buat Kategori Baru'),
        content: TextField(
          controller: _customNameController,
          decoration: const InputDecoration(
            labelText: 'Nama Kategori',
            hintText: 'Contoh: Seni',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_customNameController.text.trim().isNotEmpty) {
                setState(() {
                  _customCategoryEmoji = '';
                  _customCategoryName = _customNameController.text.trim();
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  String _getCategoryName(BucketCategory category) {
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

  String _getPriorityDescription(int priority) {
    switch (priority) {
      case 1:
        return 'Someday maybe';
      case 2:
        return 'Would be nice';
      case 3:
        return 'Important';
      case 4:
        return 'Very important';
      case 5:
        return 'Must do before I die!';
      default:
        return '';
    }
  }
}
