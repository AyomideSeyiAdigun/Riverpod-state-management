import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/controllers/home_page_controller.dart';
import 'package:flutter_state_management/models/page_data.dart';
import 'package:flutter_state_management/models/pokemon.dart';
import 'package:flutter_state_management/providers/pokemon_data_provider.dart';
import 'package:flutter_state_management/widgets/pokemon_card.dart';
import 'package:flutter_state_management/widgets/pokemon_list_tile.dart';

final HomePageControllerProvider = StateNotifierProvider<HomePageController,HomePageData>((ref){
  return HomePageController(HomePageData.initial());
});

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {


final ScrollController _allPokemonListScrollController = ScrollController();
  late HomePageController _homePageController;
  late HomePageData _homePageData;
  
  late List<String> _favouritePokemons ;


 @override
  void initState() {
    super.initState();
    _allPokemonListScrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _allPokemonListScrollController.removeListener(_scrollListener);
    _allPokemonListScrollController.dispose();
    super.dispose();
  }

  void _scrollListener(){

    if (_allPokemonListScrollController.offset >= _allPokemonListScrollController.position.maxScrollExtent * 1 && _allPokemonListScrollController.position.outOfRange) {
     _homePageController.loadData();
    }

  }

  @override
  Widget build(BuildContext context) {

    _homePageController = ref.watch(HomePageControllerProvider.notifier);
    _homePageData = ref.watch(HomePageControllerProvider);
    _favouritePokemons = ref.watch(favouritePokemonProvider);

    return Scaffold(
      body: _buildUi(context),
    );
  }
  Widget _buildUi(BuildContext context){
    return SafeArea(
   child: SingleChildScrollView(
   child: Container(
    width: MediaQuery.sizeOf(context).width,
    padding: EdgeInsets.symmetric(
      horizontal: MediaQuery.sizeOf(context).width * 0.20
    ),
  
    child: Column(
      mainAxisAlignment:MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _favouritePokemonsList(context),
      _allPokemonList(context)
      ],
    ),
  ),
),
    );
  }

  Widget _favouritePokemonsList(BuildContext context){
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        mainAxisAlignment:MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Favourites',
          style: TextStyle(
            fontSize: 15
          ),
          
        ),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.50,
          width: MediaQuery.sizeOf(context).width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
             children: [
              if(_favouritePokemons.isNotEmpty)
              SizedBox(
                
           height: MediaQuery.sizeOf(context).height * 0.48,
          width: MediaQuery.sizeOf(context).width,
                 child: GridView.builder(
                     scrollDirection: Axis.horizontal,
                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
               
                    ),
                    itemCount: _favouritePokemons.length,
                    itemBuilder: (context,index){
                      return PokemonCard(pokemonUrl: _favouritePokemons[index]);
                    }
  
                )
                    ),
              if (_favouritePokemons.isEmpty)
                const Text("No favourite pokemons yet! :("),
             ],
            ),
        ) 
        
      ],
    ),
    );
  }

  Widget _allPokemonList(BuildContext context){
    return SizedBox(
    width: MediaQuery.sizeOf(context).width,
    child: Column(
        mainAxisAlignment:MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('All pokemons ',
        style: TextStyle(
          fontSize: 25
        ),
        
      
      ),

      SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.60,
            child: ListView.builder(
              controller:_allPokemonListScrollController,
              itemCount: _homePageData.data?.results?.length ?? 0,
              itemBuilder: (context,index){
                PokemonListResult pokemon = _homePageData.data!.results![index];
              return  PokemonListTile(pokemonUrl: pokemon.url!); 
            }),
      )
        
      ],
    ),

    );
  }

}