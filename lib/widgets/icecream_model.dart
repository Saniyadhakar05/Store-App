import 'package:collection/collection.dart';
import 'package:store_app/widgets/products.dart';

class IcecreamModel {
  IcecreamModel({List<Icecreams>? icecreams}) : icecreams = icecreams ?? [];

  IcecreamModel.fromJson(Map<String, dynamic> json) {
    if (json['icecreams'] != null) {
      icecreams = <Icecreams>[];
      json['icecreams'].forEach((dynamic v) {
        icecreams.add(Icecreams.fromJson(v as Map<String, dynamic>));
      });
    }
  }

  List<Icecreams> icecreams = [];
  Icecreams? getById(int id) => icecreams.firstWhereOrNull(
        (element) => element.id == id,
      );
  Icecreams getByPosition(int pos) => icecreams[pos];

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
  int id;
  String? name;
  String? flavour;
  int? price;
  String? image;
  String? description;
  List<String>? toppings;
  List<String>? ingredients;

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['flavour'] = flavour;
    data['price'] = price;
    data['image'] = image;
    data['description'] = description;
    data['toppings'] = toppings;
    data['ingredients'] = ingredients;
    return data;
  }

  @override
  String toString() {
    return 'Name- $flavour , Price- $price';
  }
}
