class Product {

  int? id;

  String name;

  String descriptions;

  int price;

  int stock;

  String? imageUrl;

  Product({

    this.id,

    required this.name,

    required this.descriptions,

    required this.price,

    required this.stock,

    this.imageUrl,

  });

}