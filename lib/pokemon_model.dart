class PokemonModel {
  PokemonModel({required this.pokemon});

  final List<Pokemon> pokemon;

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    return PokemonModel(
      pokemon: json["pokemon"] == null
          ? []
          : List<Pokemon>.from(
              json["pokemon"]!.map((x) => Pokemon.fromJson(x)),
            ),
    );
  }
}

class Pokemon {
  Pokemon({
    required this.id,
    required this.num,
    required this.name,
    required this.img,
    required this.type,
    required this.height,
    required this.weight,
    required this.candy,
    required this.candyCount,
    required this.egg,
    required this.spawnChance,
    required this.avgSpawns,
    required this.spawnTime,
    required this.multipliers,
    required this.weaknesses,
    required this.nextEvolution,
    required this.prevEvolution,
  });

  final int? id;
  final String? num;
  final String? name;
  final String? img;
  final List<String> type;
  final String? height;
  final String? weight;
  final String? candy;
  final int? candyCount;
  final String? egg;
  final double? spawnChance;
  final double? avgSpawns;
  final String? spawnTime;
  final List<double> multipliers;
  final List<String> weaknesses;
  final List<Evolution> nextEvolution;
  final List<Evolution> prevEvolution;

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      id: json["id"],
      num: json["num"],
      name: json["name"],
      img: json["img"],
      type: json["type"] == null
          ? []
          : List<String>.from(json["type"]!.map((x) => x)),
      height: json["height"],
      weight: json["weight"],
      candy: json["candy"],
      candyCount: json["candy_count"],
      egg: json["egg"],
      spawnChance: json["spawn_chance"] != null
          ? (json["spawn_chance"] is int
                ? (json["spawn_chance"] as int).toDouble()
                : json["spawn_chance"] as double)
          : null,
      avgSpawns: json["avg_spawns"] != null
          ? (json["avg_spawns"] is int
                ? (json["avg_spawns"] as int).toDouble()
                : json["avg_spawns"] as double)
          : null,
      spawnTime: json["spawn_time"],
      multipliers: json["multipliers"] == null
          ? []
          : List<double>.from(
              (json["multipliers"] as List).map(
                (x) => x is int ? x.toDouble() : x as double,
              ),
            ),

      weaknesses: json["weaknesses"] == null
          ? []
          : List<String>.from(json["weaknesses"]!.map((x) => x)),
      nextEvolution: json["next_evolution"] == null
          ? []
          : List<Evolution>.from(
              json["next_evolution"]!.map((x) => Evolution.fromJson(x)),
            ),
      prevEvolution: json["prev_evolution"] == null
          ? []
          : List<Evolution>.from(
              json["prev_evolution"]!.map((x) => Evolution.fromJson(x)),
            ),
    );
  }
}

class Evolution {
  Evolution({required this.num, required this.name});

  final String? num;
  final String? name;

  factory Evolution.fromJson(Map<String, dynamic> json) {
    return Evolution(num: json["num"], name: json["name"]);
  }
}
