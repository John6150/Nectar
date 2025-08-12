class Product {
  final String title;
  final String price;
  final String qty;
  final String img;
  final String desc;
  final String nutrients;
  final double review;
  final String productId;
  final String category;
  final String brands;
  // final String id;
  const Product({
    required this.title,
    required this.price,
    required this.qty,
    required this.img,
    required this.desc,
    required this.nutrients,
    required this.review,
    required this.productId,
    required this.category,
    required this.brands,
    // required this.id,
  });

  factory Product.fromMap(Map<String, dynamic> json) => Product(
    title: json['name'],
    price: json['price'],
    qty: json['quantity'],
    desc: json['description'],
    img: json['image'],
    nutrients: json['nutrients'],
    review: json['review'],
    productId: json['productId'],
    category: json['category'],
    brands: json['brands'],
    // id: json['id'],
  );

  Map<String, dynamic> toJson() => {
    'name': title,
    'price': price,
    'quantity': qty,
    'description': desc,
    'image': img,
    'nutrients': nutrients,
    'review': review,
    'productId': productId,
    'category': category,
    'brands': brands,
    // 'id': id,
  };
}

class CartProd {
  final String title;
  final String price;
  final String qty;
  final String img;
  final String desc;
  final String nutrients;
  final double review;
  final String productId;
  final String category;
  final String brands;
   int? units;
   CartProd({
    required this.title,
    required this.price,
    required this.qty,
    required this.img,
    required this.desc,
    required this.nutrients,
    required this.review,
    required this.productId,
    required this.category,
    required this.brands,
    required this.units,
  });

  factory CartProd.fromMap(Map<String, dynamic> json) => CartProd(
    title: json['name'],
    price: json['price'],
    qty: json['quantity'],
    desc: json['description'],
    img: json['image'],
    nutrients: json['nutrients'],
    review: json['review'],
    productId: json['productId'],
    category: json['category'],
    brands: json['brands'],
    units: json['units'],
  );

  Map<String, dynamic> toJson() => {
    'name': title,
    'price': price,
    'quantity': qty,
    'description': desc,
    'image': img,
    'nutrients': nutrients,
    'review': review,
    'productId': productId,
    'category': category,
    'brands': brands,
    'units': units,
  };
}
