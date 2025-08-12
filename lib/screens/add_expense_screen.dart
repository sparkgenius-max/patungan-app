import 'package:flutter/material.dart';
import 'package:patunganapp/services/data_service.dart';
import 'package:patunganapp/models/expense.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();
  final DataService _dataService = DataService();

  String _selectedCategory = 'Food & Dining';
  String _selectedGroupId = '';
  String _selectedImageUrl = '';
  List<String> _selectedParticipants = [];
  bool _isLoading = false;
  String _splitMethod = 'equally';

  final List<String> _categories = [
    'Food & Dining',
    'Transportation',
    'Entertainment',
    'Utilities',
    'Accommodation',
    'Shopping',
    'Other',
  ];

  final Map<String, String> _categoryImages = {
    'Food & Dining': 'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
    'Transportation': 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
    'Entertainment': 'https://pixabay.com/get/gd59e275798407f7acf722bbe9ff3c7636409672b145b943cf6e8bf5dd2be32ece58a6c30fd00cfef7d25a974fe23c3293ae29a991542722260a6830c4aa04cb6_1280.jpg',
    'Utilities': 'https://pixabay.com/get/g5d5dde8956fc538d23439d79d4ef4d0173960a2563ae2e9706632b1523a9e0ef158e7470202eda58905dd9a44efb6f2e8c8988cccb5f8eefa123768915f3e8e2_1280.jpg',
    'Accommodation': 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
    'Shopping': 'https://pixabay.com/get/gc35c6434b5ac14270543051e3b92f4a36caee5b5b7ff647408cf123a23a69ba32f0677d423d43af630106f48f55d5fc15600a6192f44097d06b74c362d4d8b26_1280.jpg',
    'Other': 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
  };

  @override
  void initState() {
    super.initState();
    final groups = _dataService.userGroups;
    if (groups.isNotEmpty) {
      _selectedGroupId = groups.first.id;
      _selectedParticipants = [_dataService.currentUserId];
    }
    _selectedImageUrl = _categoryImages[_selectedCategory]!;
  }

  @override
  Widget build(BuildContext context) {
    final groups = _dataService.userGroups;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Expense'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveExpense,
            child: _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  )
                : Text(
                    'Save',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Amount',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _amountController,
                        decoration: InputDecoration(
                          prefixText: '\$ ',
                          hintText: '0.00',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.3),
                        ),
                        keyboardType: TextInputType.number,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter an amount';
                          }
                          final amount = double.tryParse(value);
                          if (amount == null || amount <= 0) {
                            return 'Please enter a valid amount';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Details Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Details',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          labelText: 'What was this for?',
                          hintText: _getCategoryHint(),
                          prefixIcon: const Icon(Icons.description_rounded),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (value) => _suggestCategoryFromTitle(value),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          labelText: 'Description (optional)',
                          hintText: 'Add more details...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Category Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Category',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _categories.map((category) {
                          final isSelected = _selectedCategory == category;
                          return FilterChip(
                            label: Text(category),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = category;
                                _selectedImageUrl = _categoryImages[category]!;
                              });
                            },
                            labelStyle: TextStyle(
                              color: isSelected 
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : Theme.of(context).colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                            backgroundColor: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.3),
                            selectedColor: Theme.of(context).colorScheme.primary,
                            checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                            side: BorderSide.none,
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Group Selection Card
              if (groups.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Group',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: _selectedGroupId.isNotEmpty ? _selectedGroupId : null,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: groups.map((group) {
                            return DropdownMenuItem(
                              value: group.id,
                              child: Text(group.name),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedGroupId = value!;
                              _selectedParticipants = [_dataService.currentUserId];
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // Participants Card
              if (_selectedGroupId.isNotEmpty) ...[
                _buildParticipantsCard(),
                const SizedBox(height: 20),
                _buildSplitMethodCard(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildParticipantsCard() {
    final group = _dataService.getGroupById(_selectedGroupId);
    if (group == null) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Split with',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Column(
              children: group.members.map((memberId) {
                final user = _dataService.getUserById(memberId);
                if (user == null) return const SizedBox.shrink();
                
                final isSelected = _selectedParticipants.contains(memberId);
                final isCurrentUser = memberId == _dataService.currentUserId;
                
                return CheckboxListTile(
                  title: Text(
                    isCurrentUser ? '${user.name} (You)' : user.name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: isCurrentUser ? FontWeight.w600 : FontWeight.normal,
                        ),
                  ),
                  subtitle: Text(user.email),
                  value: isSelected,
                  onChanged: isCurrentUser 
                      ? null 
                      : (value) {
                          setState(() {
                            if (value == true) {
                              _selectedParticipants.add(memberId);
                            } else {
                              _selectedParticipants.remove(memberId);
                            }
                          });
                        },
                  activeColor: Theme.of(context).colorScheme.primary,
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _saveExpense() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_selectedParticipants.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one other person to split with')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final amount = double.parse(_amountController.text);
      final splitAmount = amount / _selectedParticipants.length;
      
      final splits = <String, double>{};
      for (final participantId in _selectedParticipants) {
        splits[participantId] = splitAmount;
      }

      final expense = Expense(
        id: 'exp${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text,
        description: _descriptionController.text.isEmpty 
            ? _titleController.text 
            : _descriptionController.text,
        amount: amount,
        category: _selectedCategory,
        imageUrl: _selectedImageUrl,
        createdAt: DateTime.now(),
        createdBy: _dataService.currentUserId,
        participants: _selectedParticipants,
        splits: splits,
      );

      _dataService.addExpense(expense);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Expense added successfully! 🎉'),
            backgroundColor: Theme.of(context).colorScheme.secondary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error adding expense: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildSplitMethodCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How to split?',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            
            Column(
              children: [
                _buildSplitOption(
                  'equally',
                  'Split Equally',
                  'Everyone pays the same amount',
                  Icons.groups_rounded,
                ),
                const SizedBox(height: 12),
                _buildSplitOption(
                  'percentage',
                  'By Percentage',
                  'Custom percentage for each person',
                  Icons.pie_chart_rounded,
                ),
                const SizedBox(height: 12),
                _buildSplitOption(
                  'exact',
                  'Exact Amounts',
                  'Specify exact amount for each person',
                  Icons.calculate_rounded,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSplitOption(String method, String title, String subtitle, IconData icon) {
    final isSelected = _splitMethod == method;
    
    return GestureDetector(
      onTap: () => setState(() => _splitMethod = method),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected 
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
              : Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected 
                    ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.2)
                    : Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected 
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected 
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  String _getCategoryHint() {
    switch (_selectedCategory) {
      case 'Food & Dining':
        return 'e.g., Dinner at Pizza Place, McDonald\'s';
      case 'Transportation':
        return 'e.g., Uber to Airport, Gas Money';
      case 'Entertainment':
        return 'e.g., Movie Tickets, Concert';
      case 'Utilities':
        return 'e.g., Electricity Bill, Internet';
      case 'Accommodation':
        return 'e.g., Hotel Room, Airbnb';
      case 'Shopping':
        return 'e.g., Groceries, Household Items';
      default:
        return 'e.g., Expense Description';
    }
  }

  void _suggestCategoryFromTitle(String title) {
    final lowerTitle = title.toLowerCase();
    
    // Smart category suggestions based on keywords
    if (lowerTitle.contains(RegExp(r'(restaurant|dinner|lunch|breakfast|pizza|burger|coffee|food|eat)'))) {
      if (_selectedCategory != 'Food & Dining') {
        setState(() {
          _selectedCategory = 'Food & Dining';
          _selectedImageUrl = _categoryImages[_selectedCategory]!;
        });
      }
    } else if (lowerTitle.contains(RegExp(r'(uber|taxi|gas|fuel|transport|flight|train|bus)'))) {
      if (_selectedCategory != 'Transportation') {
        setState(() {
          _selectedCategory = 'Transportation';
          _selectedImageUrl = _categoryImages[_selectedCategory]!;
        });
      }
    } else if (lowerTitle.contains(RegExp(r'(movie|cinema|concert|game|entertainment|party)'))) {
      if (_selectedCategory != 'Entertainment') {
        setState(() {
          _selectedCategory = 'Entertainment';
          _selectedImageUrl = _categoryImages[_selectedCategory]!;
        });
      }
    } else if (lowerTitle.contains(RegExp(r'(hotel|airbnb|accommodation|rent|room)'))) {
      if (_selectedCategory != 'Accommodation') {
        setState(() {
          _selectedCategory = 'Accommodation';
          _selectedImageUrl = _categoryImages[_selectedCategory]!;
        });
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}