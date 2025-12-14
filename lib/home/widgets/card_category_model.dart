import 'package:flutter/material.dart';
import 'package:practise_auth/home/model/category_model.dart';

class CardCategoryModel extends StatelessWidget {
  final CategoryModel category ;
  const CardCategoryModel({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            flex: 3, // 👈 الجزء اللي فوق (الصورة)
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8) )
              ),
              width: double.infinity,
              child: Image.asset(
                category.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(8),bottomRight: Radius.circular(8) )
              ),
              child: Center(
                child: Text(category.name,maxLines:2,overflow:TextOverflow.ellipsis ,style: TextStyle(fontSize: 18,color: Colors.black),),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
