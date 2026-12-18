class ProductModel {
  String? id;
  String? name;
  double? price;
  String? description;
  String? imageUrl;

  ProductModel({
    this.id,
    this.name,
    this.price,
    this.description,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      description: map['description'] as String? ?? '',
      imageUrl: map['imageUrl'] as String?,
    );
  }
}
