class SubcategoryModel {
  final String id;
  final String name;
  final String categoryId;
  final String? description;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  SubcategoryModel({
    required this.id,
    required this.name,
    required this.categoryId,
    this.description,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      categoryId: json['categoryId'] ?? '',
      description: json['description'],
      status: json['status'] ?? 'active',
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'categoryId': categoryId,
      'description': description,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
