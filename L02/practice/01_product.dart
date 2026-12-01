class Product {
  final String id;
  final String name;
  final double price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  bool get isInStock => stock > 0;

  double get priceWithVat => price * 1.07;
}

void main() {
  final mouse = Product(id: 'p1', name: 'Mouse', price: 590);
  final laptop = Product(id: 'p2', name: 'Laptop', price: 32900, stock: 5);
  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);
  print(mouse);
  print(laptop.shippingLabel());
  print(mouse.isInStock);
  print(laptop.priceWithVat);
}

 class Book extends Product {     
  final String author;           

  Book({
    required super.id,           
    required super.name,
    required super.price,
    super.stock,
    required this.author,
});

@override                      
 String shippingLabel() => 'ส่งฟรีทุกกรณี';
}

void main() {
   final book = Book(id: 'b1', name: 'เรียน Flutter', price: 450, stock: 3, author: 'สมชาย');
   print(book.isInStock);
   final cart = <Product>[mouse, laptop, book];
   for (final item in cart) {                   
      print('${item.name} → ${item.shippingLabel()}');
  }
}