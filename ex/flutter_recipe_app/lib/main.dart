import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.patuaOneTextTheme(),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: recipeAppbar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ListView(
            children: [
              recipeTitle(),
              RecipeMenu(),
              RecipeMain(
                title: "Made coffee",
                imageName: "coffee",
              ),
              RecipeMain(
                title: "Made burger",
                imageName: "burger",
              ),
              RecipeMain(
                title: "Made pizza",
                imageName: "pizza",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding RecipeMenu() {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          buildMenuItem(Icons.food_bank, "All"),
          SizedBox(width: 25),
          buildMenuItem(Icons.emoji_food_beverage, "Coffee"),
          SizedBox(width: 25),
          buildMenuItem(Icons.fastfood, "Burger"),
          SizedBox(width: 25),
          buildMenuItem(Icons.local_pizza, "Pizza"),
        ],
      ),
    );
  }

  Container buildMenuItem(IconData mIcon, String text) {
    return Container(
      width: 60,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            mIcon,
            color: Colors.redAccent,
            size: 30,
          ),
          SizedBox(height: 5),
          Text(
            "${text}",
            style: TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Padding recipeTitle() {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Text(
        "Recipes",
        style: TextStyle(fontSize: 30),
      ),
    );
  }

  AppBar recipeAppbar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1.0,
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(CupertinoIcons.search),
        ),
        SizedBox(width: 15),
        IconButton(
          onPressed: () {},
          icon: Icon(
            CupertinoIcons.heart,
            color: Colors.red,
          ),
        ),
        SizedBox(width: 15),
      ],
    );
  }
}

class RecipeMain extends StatelessWidget {
  String imageName;
  String title;

  RecipeMain({required this.imageName, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 2 / 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/${imageName}.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "${title}",
            style: TextStyle(fontSize: 20),
          ),
          Text(
            "Have you ever made your own ${title}? Once you've tired a homemade ${title}, you'll never go back",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
