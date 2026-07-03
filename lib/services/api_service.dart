import '../models/product.dart';

class ApiService {

  static Future<Product> createProduct({
    required String name,
    required String descriptions,
    required int price,
    required int stock,
  }) async {

    return Product(
      id: 1,
      name: name,
      descriptions: descriptions,
      price: price,
      stock: stock,
    );
  }

  static Future<void> updateProduct({
    required int id,
    required String name,
    required String descriptions,
    required int price,
    required int stock,
  }) async {}

  static Future<void> uploadImage(
      int? id,
      dynamic image,
      ) async {}
}