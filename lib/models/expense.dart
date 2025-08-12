class Expense {
  final String id;
  final String title;
  final String description;
  final double amount;
  final String category;
  final String imageUrl;
  final DateTime createdAt;
  final String createdBy;
  final List<String> participants;
  final Map<String, double> splits;
  final bool isSettled;

  Expense({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.category,
    required this.imageUrl,
    required this.createdAt,
    required this.createdBy,
    required this.participants,
    required this.splits,
    this.isSettled = false,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      createdBy: json['createdBy'] as String,
      participants: List<String>.from(json['participants'] as List),
      splits: Map<String, double>.from(
        (json['splits'] as Map).map(
          (key, value) => MapEntry(key as String, (value as num).toDouble()),
        ),
      ),
      isSettled: json['isSettled'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'amount': amount,
      'category': category,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'createdBy': createdBy,
      'participants': participants,
      'splits': splits,
      'isSettled': isSettled,
    };
  }

  Expense copyWith({
    String? id,
    String? title,
    String? description,
    double? amount,
    String? category,
    String? imageUrl,
    DateTime? createdAt,
    String? createdBy,
    List<String>? participants,
    Map<String, double>? splits,
    bool? isSettled,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      participants: participants ?? this.participants,
      splits: splits ?? this.splits,
      isSettled: isSettled ?? this.isSettled,
    );
  }
}