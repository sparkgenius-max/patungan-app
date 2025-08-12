class Group {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final DateTime createdAt;
  final String createdBy;
  final List<String> members;
  final List<String> expenseIds;
  final Map<String, double> balances;

  Group({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    required this.createdBy,
    required this.members,
    required this.expenseIds,
    required this.balances,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      createdBy: json['createdBy'] as String,
      members: List<String>.from(json['members'] as List),
      expenseIds: List<String>.from(json['expenseIds'] as List),
      balances: Map<String, double>.from(
        (json['balances'] as Map).map(
          (key, value) => MapEntry(key as String, (value as num).toDouble()),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'createdBy': createdBy,
      'members': members,
      'expenseIds': expenseIds,
      'balances': balances,
    };
  }

  Group copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    String? createdBy,
    List<String>? members,
    List<String>? expenseIds,
    Map<String, double>? balances,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      members: members ?? this.members,
      expenseIds: expenseIds ?? this.expenseIds,
      balances: balances ?? this.balances,
    );
  }
}