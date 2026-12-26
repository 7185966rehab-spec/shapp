import 'package:flutter/material.dart';

// Abstraction: كلاس أساسي لكل البيانات
abstract class BaseModel {
  final int? id;
  const BaseModel({this.id});
  Map<String, Object?> toMap();
}

// Inheritance + Polymorphism: المستخدم وأنواعه
abstract class AppUser extends BaseModel {
  final String username;
  const AppUser({super.id, required this.username});

  String get role;
  String get roleName;
  bool get canManageProducts;

  factory AppUser.fromMap(Map<String, Object?> m) {
    final id = m['id'] as int?;
    final name = m['username'] as String;
    return m['role'] == 'admin'
        ? AdminUser(id: id, username: name)
        : CustomerUser(id: id, username: name);
  }

  @override
  Map<String, Object?> toMap() => {
    'id': id,
    'username': username,
    'role': role,
  };
}

class AdminUser extends AppUser {
  const AdminUser({super.id, required super.username});
  @override
  String get role => 'admin';
  @override
  String get roleName => 'مدير';
  @override
  bool get canManageProducts => true;
}

class CustomerUser extends AppUser {
  const CustomerUser({super.id, required super.username});
  @override
  String get role => 'user';
  @override
  String get roleName => 'عميل';
  @override
  bool get canManageProducts => false;
}

class GiftProduct extends BaseModel {
  final String title;
  final String description;
  final int price;
  final String category;

  const GiftProduct({
    super.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
  });

  factory GiftProduct.fromMap(Map<String, Object?> m) => GiftProduct(
    id: m['id'] as int?,
    title: m['title'] as String,
    description: (m['description'] as String?) ?? '',
    price: m['price'] as int,
    category: m['category'] as String,
  );

  IconData get icon {
    switch (category) {
      case 'تنسيق ورد':
        return Icons.local_florist_rounded;
      case 'تغليف مناسبات':
        return Icons.auto_awesome_rounded;
      default:
        return Icons.card_giftcard_rounded;
    }
  }

  @override
  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'category': category,
  };
}

class GiftOrder extends BaseModel {
  final String customerName;
  final String phone;
  final String address;
  final String items;
  final int totalPrice;

  const GiftOrder({
    super.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.items,
    required this.totalPrice,
  });

  factory GiftOrder.fromMap(Map<String, Object?> m) => GiftOrder(
        id: m['id'] as int?,
        customerName: m['customer_name'] as String,
        phone: m['phone'] as String,
        address: m['address'] as String,
        items: (m['items'] as String?) ?? '',
        totalPrice: m['total_price'] as int,
      );

  @override
  Map<String, Object?> toMap() => {
        'id': id,
        'customer_name': customerName,
    'phone': phone,
    'address': address,
    'items': items,
    'total_price': totalPrice,
  };
}