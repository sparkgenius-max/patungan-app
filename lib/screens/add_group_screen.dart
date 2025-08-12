import 'package:flutter/material.dart';
import 'package:patunganapp/services/data_service.dart';
import 'package:patunganapp/models/group.dart';
import 'package:patunganapp/screens/invite_friends_screen.dart';

class AddGroupScreen extends StatefulWidget {
  const AddGroupScreen({super.key});

  @override
  State<AddGroupScreen> createState() => _AddGroupScreenState();
}

class _AddGroupScreenState extends State<AddGroupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final DataService _dataService = DataService();
  
  bool _isLoading = false;
  int _currentStep = 0;
  String _selectedTemplate = '';
  String _selectedImageUrl = 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg';

  final List<GroupTemplate> _templates = [
    GroupTemplate(
      id: 'roommates',
      name: 'Roommates',
      description: 'Share rent, utilities, groceries',
      icon: Icons.home_rounded,
      color: Colors.blue,
      imageUrl: 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
      suggestedCategories: ['Utilities', 'Food & Dining', 'Accommodation'],
    ),
    GroupTemplate(
      id: 'trip',
      name: 'Trip/Travel',
      description: 'Hotels, flights, meals, activities',
      icon: Icons.flight_rounded,
      color: Colors.green,
      imageUrl: 'https://pixabay.com/get/gc35c6434b5ac14270543051e3b92f4a36caee5b5b7ff647408cf123a23a69ba32f0677d423d43af630106f48f55d5fc15600a6192f44097d06b74c362d4d8b26_1280.jpg',
      suggestedCategories: ['Transportation', 'Accommodation', 'Food & Dining', 'Entertainment'],
    ),
    GroupTemplate(
      id: 'dining',
      name: 'Dining Out',
      description: 'Restaurant bills, food orders',
      icon: Icons.restaurant_rounded,
      color: Colors.orange,
      imageUrl: 'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
      suggestedCategories: ['Food & Dining'],
    ),
    GroupTemplate(
      id: 'custom',
      name: 'Custom',
      description: 'Create your own group type',
      icon: Icons.edit_rounded,
      color: Colors.purple,
      imageUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      suggestedCategories: ['Other'],
    ),
  ];

  final List<String> _groupImages = [
    'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
    'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
    'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
    'https://pixabay.com/get/gc35c6434b5ac14270543051e3b92f4a36caee5b5b7ff647408cf123a23a69ba32f0677d423d43af630106f48f55d5fc15600a6192f44097d06b74c362d4d8b26_1280.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentStep == 0 ? 'Choose Template' : _currentStep == 1 ? 'Group Details' : 'Review & Create'),
        leading: IconButton(
          icon: Icon(_currentStep == 0 ? Icons.close_rounded : Icons.arrow_back_rounded),
          onPressed: () {
            if (_currentStep == 0) {
              Navigator.pop(context);
            } else {
              setState(() => _currentStep--);
            }
          },
        ),
        actions: [
          if (_currentStep < 2)
            TextButton(
              onPressed: _canProceed() ? _nextStep : null,
              child: Text(
                _currentStep == 1 ? 'Review' : 'Next',
                style: TextStyle(
                  color: _canProceed() ? Theme.of(context).colorScheme.primary : Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            TextButton(
              onPressed: _isLoading ? null : _saveGroup,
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
                      'Create',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: List.generate(3, (index) {
                final isActive = index <= _currentStep;
                final isCompleted = index < _currentStep;
                return Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(right: index < 2 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: isActive 
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          
          Expanded(
            child: _buildCurrentStep(),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildTemplateSelection();
      case 1:
        return _buildGroupDetails();
      case 2:
        return _buildReviewScreen();
      default:
        return _buildTemplateSelection();
    }
  }

  Widget _buildTemplateSelection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What kind of group is this?',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose a template to get started faster',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 32),
          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: _templates.length,
            itemBuilder: (context, index) {
              final template = _templates[index];
              final isSelected = _selectedTemplate == template.id;
              
              return GestureDetector(
                onTap: () => _selectTemplate(template),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected 
                          ? template.color
                          : Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                      width: isSelected ? 3 : 1,
                    ),
                    color: isSelected 
                        ? template.color.withValues(alpha: 0.1)
                        : Theme.of(context).colorScheme.surface,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: template.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            template.icon,
                            color: template.color,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          template.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          template.description,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        if (isSelected) ...[
                          const SizedBox(height: 12),
                          Icon(
                            Icons.check_circle_rounded,
                            color: template.color,
                            size: 24,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGroupDetails() {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Group Details',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Give your group a name and description',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 32),

            // Group Image Selection
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Group Image',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: NetworkImage(_selectedImageUrl),
                            fit: BoxFit.cover,
                          ),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _groupImages.map((imageUrl) {
                          final isSelected = _selectedImageUrl == imageUrl;
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedImageUrl = imageUrl),
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: isSelected 
                                      ? Border.all(
                                          color: Theme.of(context).colorScheme.primary,
                                          width: 3,
                                        )
                                      : Border.all(
                                          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                                        ),
                                  image: DecorationImage(
                                    image: NetworkImage(imageUrl),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Group Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Group Information',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Group Name',
                        hintText: _getTemplateHint(),
                        prefixIcon: const Icon(Icons.group_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a group name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: InputDecoration(
                        labelText: 'Description (Optional)',
                        hintText: 'What will you use this group for?',
                        prefixIcon: const Icon(Icons.description_rounded),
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
          ],
        ),
      ),
    );
  }

  Widget _buildReviewScreen() {
    final selectedTemplate = _templates.firstWhere(
      (t) => t.id == _selectedTemplate,
      orElse: () => _templates.last,
    );
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Review Your Group',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Everything looks good? Create your group!',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 32),

          // Group Preview
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(_selectedImageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _nameController.text.isNotEmpty ? _nameController.text : 'Group Name',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: selectedTemplate.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          selectedTemplate.icon,
                          color: selectedTemplate.color,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          selectedTemplate.name,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: selectedTemplate.color,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                  if (_descriptionController.text.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      _descriptionController.text,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Next Steps Preview
          Card(
            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'What happens next?',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildNextStepItem(context, '1', 'Group code generated automatically'),
                  _buildNextStepItem(context, '2', 'Invite friends via WhatsApp/Telegram'),
                  _buildNextStepItem(context, '3', 'Start adding expenses together'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Create Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _saveGroup,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.group_add_rounded),
                          const SizedBox(width: 8),
                          const Text('Create Group'),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextStepItem(BuildContext context, String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _selectTemplate(GroupTemplate template) {
    setState(() {
      _selectedTemplate = template.id;
      _selectedImageUrl = template.imageUrl;
      
      // Auto-fill based on template
      if (template.id != 'custom') {
        _nameController.text = '';
        _descriptionController.text = template.description;
      }
    });
  }

  String _getTemplateHint() {
    switch (_selectedTemplate) {
      case 'roommates':
        return 'e.g., Our Apartment, Room 201';
      case 'trip':
        return 'e.g., Bali Trip 2025, Weekend Getaway';
      case 'dining':
        return 'e.g., Dinner Squad, Foodie Group';
      default:
        return 'e.g., My Group';
    }
  }

  bool _canProceed() {
    switch (_currentStep) {
      case 0:
        return _selectedTemplate.isNotEmpty;
      case 1:
        return _nameController.text.isNotEmpty;
      default:
        return true;
    }
  }

  void _nextStep() {
    if (_currentStep == 1 && !_formKey.currentState!.validate()) return;
    
    setState(() {
      _currentStep++;
    });
  }

  void _saveGroup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final group = Group(
        id: 'group${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text,
        description: _descriptionController.text,
        imageUrl: _selectedImageUrl,
        createdAt: DateTime.now(),
        createdBy: _dataService.currentUserId,
        members: [_dataService.currentUserId],
        expenseIds: [],
        balances: {_dataService.currentUserId: 0.0},
      );

      _dataService.addGroup(group);

      if (mounted) {
        // Show success message first
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Group created successfully! 🎉'),
            backgroundColor: Theme.of(context).colorScheme.secondary,
          ),
        );

        // Navigate to invite friends screen immediately
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => InviteFriendsScreen(
              groupId: group.id,
              isNewGroup: true,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error creating group: $e'),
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

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}

class GroupTemplate {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String imageUrl;
  final List<String> suggestedCategories;

  GroupTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.imageUrl,
    required this.suggestedCategories,
  });
}