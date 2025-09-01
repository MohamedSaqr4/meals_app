class Meal {
  final String name;
  final String description;
  final String imageUrl;
  final double rate;
  final String cookTime;

  Meal(
      {required this.name,
      required this.description,
      required this.imageUrl,
      required this.rate,
      required this.cookTime});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'rate': rate,
      'cookTime': cookTime,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      name: map['name'],
      description: map['description'],
      imageUrl: map['imageUrl'],
      rate: map['rate'],
      cookTime: map['cookTime'],
    );
  }
}
