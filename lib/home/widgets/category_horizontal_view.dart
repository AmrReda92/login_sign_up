import 'package:flutter/material.dart';
import 'package:practise_auth/home/model/category_model.dart';
import 'package:practise_auth/home/widgets/card_category_model.dart';

class CategoryHorizontalView extends StatelessWidget {
  const CategoryHorizontalView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 3,
      child: GridView.builder(
        itemCount: categoryModel.length ,
        scrollDirection: Axis.horizontal,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
             mainAxisSpacing: 5,
             crossAxisSpacing: 10,
             childAspectRatio: .8

          ),
          itemBuilder: (context,index){
          final category = categoryModel[index];
            return CardCategoryModel(category: category);
          }
      ),
    );
  }
}
