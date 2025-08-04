import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/models/pokemon.dart';
import 'package:flutter_state_management/providers/pokemon_data_provider.dart';
import 'package:flutter_state_management/widgets/pokemon_stats_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PokemonCard extends ConsumerWidget {
  final String pokemonUrl;

  late FavouritePokemonProvider _favouritePokemonProvider;

  PokemonCard({super.key, required this.pokemonUrl});



  @override
  Widget build(BuildContext context, WidgetRef ref) {

      final pokemon = ref.watch(pokemonDataProvider(pokemonUrl));

      _favouritePokemonProvider = ref.watch(favouritePokemonProvider.notifier);
   return  pokemon.when(
      data: (data){
       return  _cardContent(context,false,data);
      },
      error: (error,StackTrace){
        return Text("Error:$error");
      },
      loading: (){
        return _cardContent(context,true,null);
      }
      );
  }

  Widget _cardContent(BuildContext context,bool isLoading, Pokemon? pokemon) {
    return  Skeletonizer(
      enabled: isLoading,
      ignoreContainers: true,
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
        child: Container(
        
          margin: EdgeInsets.symmetric( 
            horizontal: MediaQuery.sizeOf(context).width * 0.01,
            vertical: MediaQuery.sizeOf(context).height * 0.01,
          ),
          padding:EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width * 0.01,
            vertical: MediaQuery.sizeOf(context).height * 0.01,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            
            children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.start,
                 crossAxisAlignment: CrossAxisAlignment.start,
         
                 
                children: [ 
                  Text(pokemon?.name!.toUpperCase() ?? "POKEMON",
                    style: TextStyle(
         
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),
                  Text(" #${pokemon?.id.toString()}",
                    style: TextStyle(
        
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),
               ],
               ),
               Expanded(
                child: CircleAvatar(
                  radius: MediaQuery.sizeOf(context).height * 0.05,
                  backgroundImage: pokemon != null 
                    ? NetworkImage(pokemon.sprites!.frontDefault!) 
                    : null,
                ),
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("${pokemon?.moves?.length.toString() ?? 0}",
                    style: TextStyle(
                      color: Colors.white
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      if (_favouritePokemonProvider.state.contains(pokemonUrl)) {
                        _favouritePokemonProvider.removeFavouritePokemon(pokemonUrl);
                      } else {
                        _favouritePokemonProvider.addFavouritePokemon(pokemonUrl);
                      }
                    },
                    icon: const Icon(
                         Icons.favorite ,
                      color: Colors.red,
                    ),
                  
                  ),
                ],
               )
        
            ]
            ,
          ),
        ),
      ),
    );
  }


}