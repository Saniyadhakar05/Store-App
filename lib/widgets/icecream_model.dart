import 'package:store_app/widgets/products.dart';
import 'package:collection/collection.dart';

class IcecreamModel {
  IcecreamModel({List<Icecreams>? icecreams}) : icecreams = icecreams ?? [];

  List<Icecreams> icecreams = [];
  Icecreams? getById(int id) => icecreams.firstWhereOrNull(
        (element) => element.id == id,
      );
  Icecreams getByPosition(int pos) => icecreams[pos];

  IcecreamModel.fromJson(Map<String, dynamic> json) {
    if (json['icecreams'] != null) {
      icecreams = <Icecreams>[];
      json['icecreams'].forEach((dynamic v) {
        icecreams.add(new Icecreams.fromJson(v as Map<String, dynamic>));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'icecreams': icecreams.map((v) => v.toJson()).toList(),
    };
  }
}

class Icecreams extends Products {
  Icecreams({
    required this.id,
    this.name,
    this.flavour,
    this.price,
    this.image,
    this.description,
    this.toppings,
    this.ingredients,
  });
  int id;
  String? name;
  String? flavour;
  int? price;
  String? image;
  String? description;
  List<String>? toppings;
  List<String>? ingredients;

  factory Icecreams.fromJson(Map<String, dynamic> json) {
    return Icecreams(
      id: json['id'] as int,
      name: json['name'] as String?,
      flavour: json['flavour'] as String?,
      price: json['price'] as int?,
      image: json['image'] as String?,
      description: json['description'] as String?,
      toppings: json['toppings'].cast<String>() as List<String>?,
      ingredients: json['ingredients'].cast<String>() as List<String>?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['flavour'] = this.flavour;
    data['price'] = this.price;
    data['image'] = this.image;
    data['description'] = this.description;
    data['toppings'] = this.toppings;
    data['ingredients'] = this.ingredients;
    return data;
  }

  @override
  String toString() {
    return 'Name- $flavour , Price- $price';
  }
}
