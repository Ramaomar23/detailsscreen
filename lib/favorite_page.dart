import 'package:flutter/material.dart';
import 'package:project5/favorite_manager.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites =
    FavoriteManager.favorites ;
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites"),
        backgroundColor: Colors.orange,
      ),
      body: favorites.isEmpty ? Center(
        child: Text("Favorites Products"))
          :ListView.builder(itemCount: favorites.length,

          itemBuilder: (context,index)
      {
        final Product=
            favorites[index];
        return ListTile(
          leading: Image.asset(Product["image"],
          width: 150,),
          title: Text(Product["title"]),
          subtitle: Text("\$${Product["price"]}"),
        );
        },
      ),
    );
  }
}
