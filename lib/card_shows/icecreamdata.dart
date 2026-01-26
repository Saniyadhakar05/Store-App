class IcecreamData {
  List<Icecream> icecreams;
  // Icecream getById(int id) => icecreams.firstWhere((element) => element.id == id, orElse: null);
  // Icecream getByPosition(int pos) =>icecreams[pos];

  IcecreamData({required this.icecreams});

  factory IcecreamData.fromJson(Map<String, dynamic> json) {
    final list = json['icecreams'] as List? ?? [];

    return IcecreamData(
      icecreams: list
          .map((e) => Icecream.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'icecreams': icecreams.map((x) => x.toJson()).toList(),
    };
  }
}

class Icecream {
  int id;
  String name;
  String flavour;
  int price;
  String image;
  String description;
  List<String> toppings;
  List<String> ingredients;

  Icecream({
    required this.id,
    required this.name,
    required this.flavour,
    required this.price,
    required this.image,
    required this.description,
    required this.toppings,
    required this.ingredients,
  });

  factory Icecream.fromJson(Map<String, dynamic> json) {
    return Icecream(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] as String? ?? '',
      flavour: json['flavour'] as String? ?? '',
      price: int.tryParse(json['price'].toString()) ?? 0,
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ?? '',
      toppings: json['toppings'] == null
          ? <String>[]
          : List<String>.from(json['toppings'] as List),
      ingredients: List<String>.from(json['ingredients'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'flavour': flavour,
      'price': price,
      'image': image,
      'description': description,
      'toppings': toppings,
      'ingredients': ingredients,
    };
  }
}
