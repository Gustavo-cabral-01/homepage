import '../database/db_helper.dart';

class ProductRepository {
  final db = DBHelper.instance;

  Future<int> insertProduct(Map<String, dynamic> product) async {
    final database = await db.database;
    return await database.insert('products', product);
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    final database = await db.database;
    return await database.query('products');
  }

  Future<int> updateProduct(Map<String, dynamic> product) async {
    final database = await db.database;
    return await database.update('products', product, where: 'id = ?', whereArgs: [product['id']]);
  }

  Future<int> deleteProduct(int id) async {
    final database = await db.database;
    return await database.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
