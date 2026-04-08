import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../../core/enums/api_state.dart';
import '../providers/recipe_provider.dart';

class SearchScreen extends StatefulWidget {

  static const String routeName = '/search';

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  late final TextEditingController _controller;

  @override
  void initState(){
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: AppStrings.searchHint,
            border: InputBorder.none,
          ),
          onSubmitted: (String value){
            if(value.isNotEmpty){
              context.read<RecipeProvider>().searchRecipesByName(value); // .trim()
            }
          },
        ),
        actions:[
          IconButton(
            onPressed: () {
              _controller.clear();
              context.read<RecipeProvider>().clearSearchResults();
            },
            icon: Icon(Icons.cancel_outlined)
          )
        ]
      ),

      body: Consumer<RecipeProvider>(
          builder: (context, provider, child) {
            if (provider.recipeByNameState == ApiState.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.recipesByName.isEmpty) {
              return const Center(child: Text('No recipes found'));
            }
            return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: provider.recipesByName.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Column(
                        children: [
                          ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: provider.recipesByName[index].image,
                                height: 78,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(provider.recipesByName[index].title),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: AppColors.starColor,
                                      size: 14,
                                    ),
                                    Text(
                                      '4.5',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: Icon(
                              Icons.bookmark_add,
                              size: 25,
                              color: AppColors.primary,
                            ),
                          ),
                          Divider(color: AppColors.grey200, thickness: 1),
                        ],
                      ),
                    );
                  },
                ),
              );
          },
        ),

    );

  }
}