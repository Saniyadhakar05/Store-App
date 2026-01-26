import 'package:store_app/services/store.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class CartModel {
  late IcecreamModel _icecream;
  final List<int> itemsId = [];
  IcecreamModel get icecream => _icecream;
  set icecreams(IcecreamModel newItem) {
    _icecream = newItem;
  }

  void add(Icecreams icecream) {
    itemsId.add(icecream.id);
  }

  void remove(Icecreams icecream) {
    itemsId.remove(icecream.id);
  }

  List<Icecreams> get uniqueItems => itemsId
      .toSet()
      .map((id) => _icecream.getById(id))
      .whereType<Icecreams>()
      .toList();
  int quantityOf(Icecreams icecream) {
    return itemsId.where((id) => id == icecream.id).length;
  }

  // List<Icecreams> get items => itemsId.map((id)=>_icecream.getById(id)).whereType<Icecreams>().toList();
  num get totalprice => uniqueItems.fold(
        0,
        (total, current) => total + current.price! * quantityOf(current),
      );

  double get shippingCost {
    return uniqueItems.isEmpty ? 0 : 10;
  }

  double get tax {
    return uniqueItems.fold(
          0,
          (sum, val) => sum + (val.price! * quantityOf(val)),
        ) *
        0.18;
  }

  double get totalCost {
    return uniqueItems.fold(
          0,
          (sum, val) => sum + (val.price! * quantityOf(val)),
        ) +
        shippingCost +
        tax;
  }
}

class Addmutation extends VxMutation<Mystore> {
  Addmutation({required this.ice});
  final Icecreams ice;
  @override
  void perform() {
    store!.cartModel.add(ice);
  }
}

class Removemutation extends VxMutation<Mystore> {
  Removemutation({required this.ice});
  final Icecreams ice;
  @override
  void perform() {
    store!.cartModel.remove(ice);
  }
}
