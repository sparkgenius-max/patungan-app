import 'package:patunganapp/models/expense.dart';
import 'package:patunganapp/models/group.dart';
import 'package:patunganapp/models/user.dart';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // Sample users
  final List<User> _users = [
    User(
      id: 'user1',
      name: 'Alex Chen',
      email: 'alex@example.com',
      avatarUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      groupIds: ['group1', 'group2', 'group3'],
    ),
    User(
      id: 'user2',
      name: 'Maya Singh',
      email: 'maya@example.com',
      avatarUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
      groupIds: ['group1', 'group3'],
    ),
    User(
      id: 'user3',
      name: 'Jordan Kim',
      email: 'jordan@example.com',
      avatarUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      groupIds: ['group1', 'group2'],
    ),
    User(
      id: 'user4',
      name: 'Sam Taylor',
      email: 'sam@example.com',
      avatarUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      groupIds: ['group2', 'group3'],
    ),
  ];

  // Sample groups
  final List<Group> _groups = [
    Group(
      id: 'group1',
      name: 'Roomies 🏠',
      description: 'Apartment expenses and shared costs',
      imageUrl: 'https://pixabay.com/get/gaa88b91a247b8718df02d46adaf2fc18526d278c12bdc6a544e008989f7444e4202d5c9f85ad5489540cbd29e68a9dd75f3dcf68d91eb6b04c49316958a8344b_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      createdBy: 'user1',
      members: ['user1', 'user2', 'user3'],
      expenseIds: ['exp1', 'exp2', 'exp3'],
      balances: {'user1': 50.0, 'user2': -25.0, 'user3': -25.0},
    ),
    Group(
      id: 'group2',
      name: 'Weekend Warriors ⚡',
      description: 'Weekend trips and adventures',
      imageUrl: 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      createdBy: 'user1',
      members: ['user1', 'user3', 'user4'],
      expenseIds: ['exp4', 'exp5'],
      balances: {'user1': -30.0, 'user3': 15.0, 'user4': 15.0},
    ),
    Group(
      id: 'group3',
      name: 'Foodie Squad 🍕',
      description: 'Restaurant visits and food delivery',
      imageUrl: 'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      createdBy: 'user2',
      members: ['user1', 'user2', 'user4'],
      expenseIds: ['exp6', 'exp7'],
      balances: {'user1': 20.0, 'user2': -5.0, 'user4': -15.0},
    ),
  ];

  // Sample expenses
  final List<Expense> _expenses = [
    Expense(
      id: 'exp1',
      title: 'Grocery Shopping',
      description: 'Weekly groceries for the apartment',
      amount: 150.0,
      category: 'Food & Dining',
      imageUrl: 'https://pixabay.com/get/gc35c6434b5ac14270543051e3b92f4a36caee5b5b7ff647408cf123a23a69ba32f0677d423d43af630106f48f55d5fc15600a6192f44097d06b74c362d4d8b26_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      createdBy: 'user1',
      participants: ['user1', 'user2', 'user3'],
      splits: {'user1': 50.0, 'user2': 50.0, 'user3': 50.0},
    ),
    Expense(
      id: 'exp2',
      title: 'Electricity Bill',
      description: 'Monthly electricity payment',
      amount: 120.0,
      category: 'Utilities',
      imageUrl: 'https://pixabay.com/get/g5d5dde8956fc538d23439d79d4ef4d0173960a2563ae2e9706632b1523a9e0ef158e7470202eda58905dd9a44efb6f2e8c8988cccb5f8eefa123768915f3e8e2_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      createdBy: 'user2',
      participants: ['user1', 'user2', 'user3'],
      splits: {'user1': 40.0, 'user2': 40.0, 'user3': 40.0},
    ),
    Expense(
      id: 'exp3',
      title: 'Netflix Subscription',
      description: 'Monthly Netflix premium plan',
      amount: 15.99,
      category: 'Entertainment',
      imageUrl: 'https://pixabay.com/get/gd59e275798407f7acf722bbe9ff3c7636409672b145b943cf6e8bf5dd2be32ece58a6c30fd00cfef7d25a974fe23c3293ae29a991542722260a6830c4aa04cb6_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      createdBy: 'user3',
      participants: ['user1', 'user2', 'user3'],
      splits: {'user1': 5.33, 'user2': 5.33, 'user3': 5.33},
      isSettled: true,
    ),
    Expense(
      id: 'exp4',
      title: 'Beach Trip Gas',
      description: 'Gas for weekend beach trip',
      amount: 80.0,
      category: 'Transportation',
      imageUrl: 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      createdBy: 'user1',
      participants: ['user1', 'user3', 'user4'],
      splits: {'user1': 26.67, 'user3': 26.67, 'user4': 26.67},
    ),
    Expense(
      id: 'exp5',
      title: 'Airbnb Weekend',
      description: 'Mountain cabin for the weekend',
      amount: 240.0,
      category: 'Accommodation',
      imageUrl: 'https://pixabay.com/get/g35ac0d92e966c02fc2580f82e7c4b38216c18069f59f892fe7f647645b781cf1884fa9d2760a7fe592a9d552f35eb129a3838106f65f4b16b9bda9b1afeac437_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      createdBy: 'user4',
      participants: ['user1', 'user3', 'user4'],
      splits: {'user1': 80.0, 'user3': 80.0, 'user4': 80.0},
    ),
    Expense(
      id: 'exp6',
      title: 'Pizza Night 🍕',
      description: 'Late night pizza order',
      amount: 45.0,
      category: 'Food & Dining',
      imageUrl: 'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      createdBy: 'user2',
      participants: ['user1', 'user2', 'user4'],
      splits: {'user1': 15.0, 'user2': 15.0, 'user4': 15.0},
    ),
    Expense(
      id: 'exp7',
      title: 'Sushi Dinner',
      description: 'Birthday celebration dinner',
      amount: 120.0,
      category: 'Food & Dining',
      imageUrl: 'https://pixabay.com/get/g82f2502c8ee98f7923709cd1338381418496ee8502b3967f48fed5dae8af727afb8b4a2c40e1cfe2f22ebe0d8f56f6998c4dcc8540843530ce714b5fc702548c_1280.jpg',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      createdBy: 'user1',
      participants: ['user1', 'user2', 'user4'],
      splits: {'user1': 40.0, 'user2': 40.0, 'user4': 40.0},
    ),
  ];

  String currentUserId = 'user1';

  // Getters
  List<User> get users => List.unmodifiable(_users);
  List<Group> get groups => List.unmodifiable(_groups);
  List<Expense> get expenses => List.unmodifiable(_expenses);

  User get currentUser => _users.firstWhere((user) => user.id == currentUserId);

  List<Group> get userGroups => _groups.where((group) => group.members.contains(currentUserId)).toList();

  List<Expense> getExpensesForGroup(String groupId) {
    final group = _groups.firstWhere((g) => g.id == groupId);
    return _expenses.where((expense) => group.expenseIds.contains(expense.id)).toList();
  }

  List<Expense> get recentExpenses {
    final userGroupIds = userGroups.map((g) => g.id).toList();
    return _expenses
        .where((expense) => expense.participants.contains(currentUserId))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  Group? getGroupById(String id) {
    try {
      return _groups.firstWhere((group) => group.id == id);
    } catch (e) {
      return null;
    }
  }

  Expense? getExpenseById(String id) {
    try {
      return _expenses.firstWhere((expense) => expense.id == id);
    } catch (e) {
      return null;
    }
  }

  // Calculate balance for current user
  double getUserBalance() {
    double balance = 0.0;
    for (final group in userGroups) {
      balance += group.balances[currentUserId] ?? 0.0;
    }
    return balance;
  }

  // Add new expense
  void addExpense(Expense expense) {
    _expenses.add(expense);
    
    // Update group's expense list
    for (final group in _groups) {
      if (group.members.any((member) => expense.participants.contains(member))) {
        final updatedGroup = group.copyWith(
          expenseIds: [...group.expenseIds, expense.id],
        );
        final index = _groups.indexWhere((g) => g.id == group.id);
        _groups[index] = updatedGroup;
        break;
      }
    }
  }

  // Add new group
  void addGroup(Group group) {
    _groups.add(group);
  }

  // Add dummy users for demo mode
  void enableDemoMode(String groupId) {
    final group = getGroupById(groupId);
    if (group == null) return;

    // Add dummy users if they don't exist
    final dummyUsers = [
      User(
        id: 'demo_user1',
        name: 'Sarah Wilson',
        email: 'sarah.w@example.com',
        avatarUrl: 'https://pixabay.com/get/g5d5dde8956fc538d23439d79d4ef4d0173960a2563ae2e9706632b1523a9e0ef158e7470202eda58905dd9a44efb6f2e8c8988cccb5f8eefa123768915f3e8e2_1280.jpg',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        groupIds: [groupId],
      ),
      User(
        id: 'demo_user2',
        name: 'Ravi Patel',
        email: 'ravi.p@example.com',
        avatarUrl: 'https://pixabay.com/get/gd59e275798407f7acf722bbe9ff3c7636409672b145b943cf6e8bf5dd2be32ece58a6c30fd00cfef7d25a974fe23c3293ae29a991542722260a6830c4aa04cb6_1280.jpg',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        groupIds: [groupId],
      ),
    ];

    // Add users that don't already exist
    for (final dummyUser in dummyUsers) {
      if (!_users.any((u) => u.id == dummyUser.id)) {
        _users.add(dummyUser);
      }
    }

    // Update group with new members
    final updatedMembers = [...group.members];
    final updatedBalances = Map<String, double>.from(group.balances);
    
    for (final dummyUser in dummyUsers) {
      if (!updatedMembers.contains(dummyUser.id)) {
        updatedMembers.add(dummyUser.id);
        updatedBalances[dummyUser.id] = 0.0;
      }
    }

    final updatedGroup = group.copyWith(
      members: updatedMembers,
      balances: updatedBalances,
    );

    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index != -1) {
      _groups[index] = updatedGroup;
    }
  }

  // Update expense
  void updateExpense(Expense expense) {
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
    }
  }
}