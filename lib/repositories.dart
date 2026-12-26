import 'package:sqflite/sqflite.dart';

import 'models.dart';
import 'sqflite.dart';

// Abstraction: واجهة للإضافة في أي جدول
abstract class Repository<T extends BaseModel> {
  final SqlDb database = SqlDb();
  Future<int> add(T item);
}

class GiftRepository extends Repository<GiftProduct> {
  Future<List<GiftProduct>> getAll() async =>
      (await database.getGifts()).map(GiftProduct.fromMap).toList();

  @override
  Future<int> add(GiftProduct item) =>
      database.addGift(item.title, item.description, item.price, item.category);

  Future<int> update(GiftProduct item) => database.updateGift(
    item.id!,
    item.title,
    item.description,
    item.price,
    item.category,
  );

  Future<int> delete(int id) => database.deleteGift(id);
}

class OrderRepository extends Repository<GiftOrder> {
  // الأحدث أولاً
  Future<List<GiftOrder>> getAll() async =>
      (await database.getOrders()).reversed.map(GiftOrder.fromMap).toList();

  @override
  Future<int> add(GiftOrder item) => database.addOrder(
    item.customerName,
    item.phone,
    item.address,
    item.items,
    item.totalPrice,
  );
}

class UserRepository {
  final SqlDb _database = SqlDb();

  Future<AppUser?> login(String username, String password) async {
    final row = await _database.login(username, password);
    return row == null ? null : AppUser.fromMap(row);
  }

  // يرجع false لو الاسم مستعمل
  Future<bool> register(String username, String password) async {
    try {
      await _database.addUser(username, password, 'user');
      return true;
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) return false;
      rethrow;
    }
  }
}