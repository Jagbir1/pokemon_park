import 'package:flutter/material.dart';
import 'package:pokemon_park/pokemon_model.dart';

class PokemonDetail extends StatelessWidget {
  const PokemonDetail({super.key, required this.pokemon});
  final Pokemon pokemon;

  bodyWidget(context) => Stack(
    children: <Widget>[
      Positioned(
        height: MediaQuery.of(context).size.height / 1.5,
        width: MediaQuery.of(context).size.width - 20,
        left: 10,
        top: MediaQuery.of(context).size.height * 0.1,

        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(height: 80),
              Text(
                pokemon.name!,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('Height: ${pokemon.height}'),
              Text('Weight: ${pokemon.weight}'),
              Text('Pokemon Types: '),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: pokemon.type
                    .map(
                      (t) => FilterChip(
                        backgroundColor: Colors.amber,
                        label: Text(t),
                        onSelected: (bool value) {},
                      ),
                    )
                    .toList(),
              ),
              Text('Pokemon Weaknesses: '),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: pokemon.weaknesses
                      .map(
                        (t) => FilterChip(
                          backgroundColor: Colors.red,
                          label: Text(t),
                          labelStyle: TextStyle(color: Colors.white),
                          onSelected: (bool value) {},
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      Align(
        alignment: Alignment.topCenter,
        child: Hero(
          tag: pokemon.img!,
          child: Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(pokemon.img!),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan,
      appBar: AppBar(
        title: Text(pokemon.name!, style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),
      body: bodyWidget(context),
    );
  }
}
