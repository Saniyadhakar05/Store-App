import 'package:store_app/services/badge_service.dart';
import 'package:store_app/widgets/icecream_model.dart';
import 'package:velocity_x/velocity_x.dart';

class Mystore extends VxStore {
  Mystore() {
    icecreams = IcecreamModel();
    cartModel = CartModel();
    cartModel.icecreams = icecreams;
  }
  late IcecreamModel icecreams;
  late CartModel cartModel;
}
