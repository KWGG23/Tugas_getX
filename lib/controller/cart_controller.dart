import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  final RxList<Product> _cartItems = <Product>[].obs;

  List<Product> get cartItems => _cartItems;
  int get itemCount => _cartItems.length;
  double get totalPrice =>
      _cartItems.fold(0.0, (sum, item) => sum + item.price);

  void addProduct(Product product) {
    _cartItems.add(product);
    Get.snackbar(
      'Keranjang',
      '${product.title} ditambahkan ke keranjang',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void removeProduct(int index) {
    _cartItems.removeAt(index);
  }
}
