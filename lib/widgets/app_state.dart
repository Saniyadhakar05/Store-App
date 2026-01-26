import 'package:flutter/material.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:store_app/widgets/products.dart';

double salestax = 0.18;
double shippingcharges = 10;

class AppState extends ChangeNotifier {
  int currentindex = 0;

  void changeindex(int index) {
    currentindex = index;
    notifyListeners();
  }

  List<Icecreams> _availableProduct = [];
  final _productsInCart = <int, int>{};

  Map<int, int> get productsInCart {
    return Map.from(_productsInCart);
  }

  Icecreams getProductById(int id) {
    return _availableProduct.firstWhere((element) => element.id == id);
  }

  // List<Products> get availableProduct{
  //   return List.from(_availableProduct);
  // }
  List<Icecreams> get getProducts {
    return _availableProduct;
  }

  int get totalCartQuantity {
    return _productsInCart.values.fold(0, (sum, val) => sum + val);
  }

  double get subTotalCost {
    return _productsInCart.keys
        // ignore: lines_longer_than_80_chars
        .map((id) => _availableProduct[id].price! * _productsInCart[id]!)
        .fold(0, (sum, val) => sum + val);
  }

  double get shippingCost {
    return _productsInCart.isEmpty ? 0 : 10;
  }

  double get tax {
    return subTotalCost * salestax;
  }

  double get totalCost {
    return subTotalCost + shippingCost + tax;
  }

  void addProductsNotify(int productId) {
    if (!_productsInCart.containsKey(productId)) {
      _productsInCart[productId] = 1;
    } else {
      _productsInCart[productId] = _productsInCart[productId]! + 1;
    }
    notifyListeners();
  }

  void removeItemsFromCart(int productId) {
    if (_productsInCart.containsKey(productId)) {
      if (_productsInCart[productId] == 1) {
        _productsInCart.remove(productId);
      } else {
        _productsInCart[productId] = _productsInCart[productId]! - 1;
      }
    }
    notifyListeners();
  }

  void get clearCart {
    _productsInCart.clear();
    notifyListeners();
  }

  List<Icecreams> search(String query) {
    return _availableProduct
        // ignore: lines_longer_than_80_chars
        .where(
          (product) =>
              product.flavour!.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  Future<void> loadProducts() async {
    _availableProduct = await Products.loadAllIcecream();
    notifyListeners();
  }
}
