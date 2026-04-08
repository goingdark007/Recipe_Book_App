import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {

  RecipeModel({
    required super.id,
    required super.title,
    required super.image,
    required super.imageType,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
        id: json['id'],
        title: json['title'],
        image: json['image'],
        imageType: json['imageType']
    );
  }



  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['image'] = image;
    data['imageType'] = imageType;
    return data;
  }

}