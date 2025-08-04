import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/models/pokemon.dart';
import 'package:flutter_state_management/serivices/database_service.dart';
import 'package:flutter_state_management/serivices/http_service.dart';
import 'package:get_it/get_it.dart';

final pokemonDataProvider = FutureProvider.family<Pokemon?,String>((ref,url) async{
  HttpService httpService = GetIt.instance.get<HttpService>();
  Response? res = await httpService.get(url);
  if (res != null && res.data != null) {
    return Pokemon.fromJson(res.data);
  }
  return null;
});

final favouritePokemonProvider = StateNotifierProvider<FavouritePokemonProvider,List<String>>((ref){
  return FavouritePokemonProvider([]);
});

class FavouritePokemonProvider extends StateNotifier<List<String>>{

  final DatabaseService _databaseService = GetIt.instance.get<DatabaseService>();
  String FAVORITE_POKEMON_KEY = "FAVORITE_POKEMON_KEY";

  FavouritePokemonProvider (super._state){
    _setUp();
  }
  Future<void> _setUp()async {
    List<String>? favouritePokemons = await _databaseService.getList(FAVORITE_POKEMON_KEY);
          state = favouritePokemons ?? [];
  }

  void addFavouritePokemon(String url){ 
    state = [...state,url];
    _databaseService.saveList(FAVORITE_POKEMON_KEY, state);

  }


  void removeFavouritePokemon(String url){
    state =  state.where((e)=> e != url).toList();
    _databaseService.saveList(FAVORITE_POKEMON_KEY, state);
  }


} 