import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/pages/home_page.dart';
import 'package:flutter_state_management/serivices/database_service.dart';
import 'package:flutter_state_management/serivices/http_service.dart';
import 'package:get_it/get_it.dart';

void main() async {
  await _setUpServices();
  runApp(const MyApp());
}

Future<void> _setUpServices() async {
  GetIt.instance.registerSingleton<HttpService>(HttpService());

  GetIt.instance.registerSingleton<DatabaseService>(DatabaseService());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
 @override
  Widget build(BuildContext context) { 
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PokeDex',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
          useMaterial3: true,
    
        ),
        home: HomePage(),
      
      ),
    );
  }
}
