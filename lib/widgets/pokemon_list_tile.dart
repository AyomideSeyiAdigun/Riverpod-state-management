import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/models/pokemon.dart';
import 'package:flutter_state_management/providers/pokemon_data_provider.dart';
import 'package:flutter_state_management/widgets/pokemon_stats_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PokemonListTile extends ConsumerWidget {

  late FavouritePokemonProvider _favouritePokemonProvider;

  late List<String> _favouritePokemons;

  final String pokemonUrl;

  PokemonListTile({super.key, required this.pokemonUrl});


  @override
  Widget build(BuildContext context, WidgetRef ref) { 

    _favouritePokemonProvider = ref.watch(favouritePokemonProvider.notifier);
    
    _favouritePokemons = ref.watch(favouritePokemonProvider);


    final pokemon = ref.watch(pokemonDataProvider(pokemonUrl));
    

    return  pokemon.when(
      data: (data){
       return  _tile(context,false,data);
      },
      error: (error,StackTrace){
        return Text("Error:$error");
      },
      loading: (){
        return _tile(context,true,null);
      }
      );
  }

  Widget _tile(BuildContext context,bool isLoading,
  Pokemon? pokemon ){
    return Skeletonizer(
      enabled: isLoading,
      child: GestureDetector(
        onTap: () {
         if (!isLoading) {
           showDialog(context: context, builder: (_){
            return PokemonStatsCard(
              pokemonUrl: pokemonUrl,
            );
           });
         }
        },
        child: ListTile(
          leading: pokemon != null ? CircleAvatar(backgroundImage: NetworkImage(pokemon.sprites!.frontDefault!),) :CircleAvatar() ,
          title: Text(pokemon != null ? pokemon.name!.toUpperCase():"Currently loading name for Pokemon"),
          subtitle: Text("Has ${pokemon?.moves?.length.toString() ?? 0} moves"),
          trailing: IconButton(onPressed: (){
            if(_favouritePokemons.contains(pokemonUrl)){
              _favouritePokemonProvider.removeFavouritePokemon(pokemonUrl);
            }else{
              _favouritePokemonProvider.addFavouritePokemon(pokemonUrl);
            }
          }, icon: Icon(
            _favouritePokemons.contains(pokemonUrl)?
            Icons.favorite  :     Icons.favorite_border,
            color: Colors.red,
            )),
        ),
      ),
      
    );
  }

}