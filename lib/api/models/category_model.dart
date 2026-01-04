class CategoryModel {
  final String id;
  final String name;
  final CategoryRoleData? roleId;
  final bool isSystem;
  final String? categoryIcon;
  final String? description;
  final bool hasSubCategories;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.roleId,
    required this.isSystem,
    this.categoryIcon,
    this.description,
    required this.hasSubCategories,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      roleId: json['roleId'] != null
          ? CategoryRoleData.fromJson(json['roleId'])
          : null,
      isSystem: json['isSystem'] ?? false,
      categoryIcon: json['categoryIcon'],
      description: json['description'],
      hasSubCategories: json['hasSubCategories'] ?? false,
      status: json['status'] ?? 'active',
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'roleId': roleId?.toJson(),
      'isSystem': isSystem,
      'categoryIcon': categoryIcon,
      'description': description,
      'hasSubCategories': hasSubCategories,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class CategoryRoleData {
  final String id;
  final String name;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  CategoryRoleData({
    required this.id,
    required this.name,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryRoleData.fromJson(Map<String, dynamic> json) {
    return CategoryRoleData(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      deletedAt: json['deleted_at'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'deleted_at': deletedAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
