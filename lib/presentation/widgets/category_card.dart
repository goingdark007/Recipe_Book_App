import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';

class CategoryCard extends StatefulWidget{

  final ValueChanged<int> onTap;
  final String initialValue;


  const CategoryCard({super.key, required this.onTap, required this.initialValue});

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {

  late final ValueNotifier<String> selectedCategory;

  @override
  void initState(){
    super.initState();
    selectedCategory = ValueNotifier<String>(widget.initialValue);
  }

  @override
  void dispose(){
    selectedCategory.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder<String>(
      valueListenable: selectedCategory,
      builder: (BuildContext context,String value, _ ) {
        return SizedBox(
          height: 40,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: AppStrings.recipeCategories.length,
              itemBuilder: (BuildContext context, int index){

                final String category = AppStrings.recipeCategories[index];

                final isSelected = category == value;

                return InkWell(
                    onTap: () {
                      selectedCategory.value = category;
                     widget.onTap(index);
                    },
                    borderRadius: BorderRadius.circular(100),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Container(
                        padding: .symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primaryLight : AppColors.white70,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected ? AppColors.primaryLight : AppColors.grey,
                            )
                        ),
                        child: Text(
                            category,
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: isSelected ? AppColors.white70 : AppColors.grey
                            )
                        ),

                      ),
                    )
                );

              }
          ),
        );
      }
    );

  }
}