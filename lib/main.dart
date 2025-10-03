import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demo Action",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: Text("Demo Actions"),
        actions: [
          // Ations avec IconButton
          IconButton(
            onPressed: () {
              var snackBar = SnackBar(
                content: Text("Prende une photo"),
                duration: Duration(seconds: 3),
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            icon: Icon(Icons.photo_camera),
          ),
          IconButton(
            onPressed: () {
              var snackBar = SnackBar(
                content: Text("Faire une recherche"),
                duration: Duration(seconds: 3),
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            icon: Icon(Icons.search),
          ),

          // Button de menu
          PopupMenuButton(
            //icône pour accéder au menu flottant
            icon: Icon(Icons.more_vert),
            //décalage du menu vert le bas
            offset: Offset(0, 45),
            //construction des menus
            itemBuilder: (context) => <PopupMenuEntry>[
              //premier menu
              PopupMenuItem(
                value: 0,
                onTap: () {
                  var snackBar = SnackBar(
                    content: Text("Après un clic sur le menu 1"),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                child: Text("Menu 1"),
              ),
              // widget de séparateur optionnel
              PopupMenuDivider(),
              //deuxième menu
              PopupMenuItem(
                value: 0,
                onTap: () {
                  var snackBar = SnackBar(
                    content: Text("Aprés un clic sur le menu paramétre"),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                child: Text("Paramétres"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
