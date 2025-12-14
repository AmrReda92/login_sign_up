class CategoryModel {
  final String id ;
  final String image ;
  final String name ;

  const CategoryModel({required this.name, required this.image, required this.id});

}


 const List<CategoryModel> categoryModel =[
   CategoryModel(
       name: "Pressure medicine",
       image: "assets/images/pressuree.jpg",
       id: "0"
   ),
   CategoryModel(
       name: "Headace medicine",
       image: "assets/images/headache.jpg",
       id: "1"
   ),
   CategoryModel(
       name: "woman medicine",
       image: "assets/images/womann.png",
       id: "2"
   ),
   CategoryModel(
       name: "Pep medicine",
       image: "assets/images/pep.png",
       id: "3"
   ),

 ];