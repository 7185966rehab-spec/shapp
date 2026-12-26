import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
// ignore_for_file: avoid_print

class SqlDb {
  static Database? _db;

  Future<Database?> get db async {
    _db ??= await initialDB();
    return _db;
  }

  Future<Database> initialDB() async {
    String databasepath = await getDatabasesPath();
    String path = join(databasepath, 'shigafa_v6.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(Database db, int oldversion, int newversion) async {
    print("onUpgrade =====================================");
  }

  Future<void> _onCreate(Database db, int version) async {
    // 1. جدول المستخدمين (للـ Login والصلاحيات)
    await db.execute('''
      CREATE TABLE "users" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "username" TEXT NOT NULL UNIQUE,
        "password" TEXT NOT NULL,
        "role" TEXT NOT NULL
      )
    ''');

    // 2. جدول الهدايا (المنتجات)
    await db.execute('''
      CREATE TABLE "gifts" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "title" TEXT NOT NULL,
        "description" TEXT,
        "price" INTEGER NOT NULL,
        "category" TEXT NOT NULL,
        "image" TEXT
      )
    ''');

    // 3. جدول الطلبات
    await db.execute('''
      CREATE TABLE "orders" (
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "customer_name" TEXT NOT NULL,
        "phone" TEXT NOT NULL,
        "address" TEXT NOT NULL,
        "items" TEXT,
        "total_price" INTEGER NOT NULL
      )
    ''');

    // بيانات جاهزة للتجربة
    await db.insert('users', {
      'username': 'admin',
      'password': '1234',
      'role': 'admin',
    });
    await db.insert('users', {
      'username': 'user',
      'password': '1234',
      'role': 'user',
    });

    final gifts = [
      ['بوكس شغف الملكي', 'تغليف موف ووردي مع شريط ساتان وبطاقة إهداء', 95, 'بوكسات هدايا'],
      ['بوكس الذكريات الناعمة', 'تنسيق هادئ ومرتب للمناسبات الخاصة والتهاني', 120, 'بوكسات هدايا'],
      ['تغليف مناسبات فاخر', 'تجهيز متكامل للهدايا والأعياد مع شريط أنيق ولمسة خاصة', 45, 'تغليف مناسبات'],
      ['باقة ورد وتغليف راقٍ', 'لمسة وردية أنيقة مع تغليف احترافي متكامل', 75, 'باقات ورد'],
      ['تغليف هدايا مواليد وأعياد', 'تنسيق وردي وموف هادئ مع بطاقة تهنئة وشريط أنيق', 55, 'تغليف مناسبات'],
      ['بوكس إهداء متكامل', 'تشكيلة مرتبة بعناية مع تغليف فاخر جاهز للإهداء', 135, 'بوكسات هدايا'],
      ['باقات ورد وبوكس أنيق', 'لمسة ورد ناعمة مع تنسيق متناسق يليق بكل مناسبة', 85, 'باقات ورد'],
      ['دبدوب الحب', 'دبدوب ناعم مع تغليف هدية وبطاقة إهداء', 65, 'دباديب'],
      ['دبدوب الورد', 'دبدوب مع ورد صناعي وتغليف أنيق', 80, 'دباديب'],
      ['دبدوب الأحلام', 'دبدوب كبير بشريط ساتان للمناسبات', 110, 'دباديب'],
      ['دبدوب الهدية', 'دبدوب صغير مع بوكس هدية جاهز للإهداء', 55, 'دباديب'],
      ['تغليف هدايا بالورد', 'تغليف أنيق مع ورد وشريط للمناسبات', 60, 'تغليف مناسبات'],
    ];
    for (final g in gifts) {
      await db.insert('gifts', {
        'title': g[0],
        'description': g[1],
        'price': g[2],
        'category': g[3],
      });
    }
    print("onCreate =====================================");
  }

  // select
  Future<List<Map<String, Object?>>> selectData(String sql, [List<Object?>? args]) async {
    Database? mydb = await db;
    List<Map<String, Object?>> response = await mydb!.rawQuery(sql, args);
    return response;
  }

  // insert
  Future<int> insertData(String sql, [List<Object?>? args]) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql, args);
    print("======== response ======== $response");
    return response;
  }

  // update
  Future<int> updateData(String sql, [List<Object?>? args]) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql, args);
    print("======== response ======== $response");
    return response;
  }

  // delete
  Future<int> deleteData(String sql, [List<Object?>? args]) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql, args);
    print("======== response ======== $response");
    return response;
  }

  // ===== دوال جاهزة =====

  // تسجيل الدخول: يرجع المستخدم أو null
  Future<Map<String, Object?>?> login(String username, String password) async {
    final res = await selectData(
      'SELECT * FROM users WHERE username = ? AND password = ?',
      [username, password],
    );
    return res.isEmpty ? null : res.first;
  }

  // إضافة منتج جديد (للـ admin)
  Future<int> addGift(
    String title,
    String description,
    int price,
    String category,
  ) async {
    return await insertData(
      'INSERT INTO gifts (title, description, price, category) VALUES (?, ?, ?, ?)',
      [title, description, price, category],
    );
  }

  // كل المنتجات
  Future<List<Map<String, Object?>>> getGifts() async {
    return await selectData('SELECT * FROM gifts');
  }

  // حفظ طلب
  Future<int> addOrder(
    String name,
    String phone,
    String address,
    String items,
    int total,
  ) async {
    return await insertData(
      'INSERT INTO orders (customer_name, phone, address, items, total_price) VALUES (?, ?, ?, ?, ?)',
      [name, phone, address, items, total],
    );
  }

  // ===== الهدايا: حذف + تعديل =====

  Future<int> deleteGift(int id) async {
    return await deleteData('DELETE FROM gifts WHERE id = ?', [id]);
  }

  Future<int> updateGift(
    int id,
    String title,
    String description,
    int price,
    String category,
  ) async {
    return await updateData(
      'UPDATE gifts SET title = ?, description = ?, price = ?, category = ? WHERE id = ?',
      [title, description, price, category, id],
    );
  }

  // ===== المستخدمين: إضافة + عرض + تعديل + حذف =====

  Future<int> addUser(String username, String password, String role) async {
    return await insertData(
      'INSERT INTO users (username, password, role) VALUES (?, ?, ?)',
      [username, password, role],
    );
  }

  Future<List<Map<String, Object?>>> getUsers() async {
    return await selectData('SELECT * FROM users');
  }

  Future<int> updateUser(int id, String username, String password, String role) async {
    return await updateData(
      'UPDATE users SET username = ?, password = ?, role = ? WHERE id = ?',
      [username, password, role, id],
    );
  }

  Future<int> deleteUser(int id) async {
    return await deleteData('DELETE FROM users WHERE id = ?', [id]);
  }

  // ===== الطلبات: عرض + تعديل + حذف =====

  Future<List<Map<String, Object?>>> getOrders() async {
    return await selectData('SELECT * FROM orders');
  }

  Future<int> updateOrder(int id, String name, String phone, String address) async {
    return await updateData(
      'UPDATE orders SET customer_name = ?, phone = ?, address = ? WHERE id = ?',
      [name, phone, address, id],
    );
  }

  Future<int> deleteOrder(int id) async {
    return await deleteData('DELETE FROM orders WHERE id = ?', [id]);
  }
}