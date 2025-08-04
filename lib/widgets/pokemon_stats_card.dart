import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/providers/pokemon_data_provider.dart';

class PokemonStatsCard extends ConsumerWidget {
 
  final String pokemonUrl;

   const PokemonStatsCard({
 
    super.key,
    required this.pokemonUrl,
  });

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final pokemonData = ref.watch(pokemonDataProvider(pokemonUrl));

    return AlertDialog(
      title: Text("Pokemon Stats"),
      content:  pokemonData.when(
        data: (data){
          
          return Column(
            
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
           
            children: data?.stats?.map((stat) {
              return Text("${stat.stat!.name!.toUpperCase()}: ${stat.baseStat}");
            }).toList() ??[],
          );
      }, error: (error,StackTrace){
        return Text("Error: $error");
      }, loading: () {
        return const Center(child: CircularProgressIndicator());
      }),
 
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Close"),
        ),
      ],
    );
   
  }

}