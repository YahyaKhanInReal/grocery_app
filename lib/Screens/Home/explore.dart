import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Home/beverages.dart';
import 'package:grocery_app/Screens/admin/add_category.dart';
import 'package:grocery_app/Services/categoryService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Widgets/customCategoryContainer.dart';
import 'package:grocery_app/model/categoryModel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:grocery_app/model/product_model.dart';
import 'package:provider/provider.dart';

import '../../Widgets/custom_appbar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  TextEditingController searchController = TextEditingController();
  String searchText = "";
  List<CategoryModel> categoriesList = [
    CategoryModel(
      categoryImage: AppAssets.product1,
      categoryName: "Fruits & Vegetables",
    ),
    CategoryModel(
      categoryImage: AppAssets.product1,
      categoryName: "Fruits & Vegetables",
    ),
    CategoryModel(
      categoryImage: AppAssets.product1,
      categoryName: "Fruits & Vegetables",
    ),

  ];
  @override
  void dispose(){
    super.dispose();
    searchController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark ;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: "Explore",leading: Text("")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (value){
                setState(() {
                  searchText = value.trim();
                });
              },
              decoration: InputDecoration(
                hint: Text("Search store",style:TextStyle(
                  color: isDark ? Colors.black : Colors.grey ,
                ),),
                suffixIcon: searchController.text.isNotEmpty ? IconButton(onPressed: (){
                  searchController.clear();
                  setState(() {
                    searchText = "";
                  });
                }, icon:Icon(Icons.close))
                : null,
                fillColor: Color(0xffF2F3F2),
                filled: true,
                prefixIcon : Icon(Icons.search) ,
                border: OutlineInputBorder(
                  borderRadius: .circular(15),
                  borderSide: .none,
                ),
              ),
            ),
            SizedBox(height: 20),

            StreamProvider<List<CategoryModel>>.value(
              value: searchText.isEmpty ?
              CategoryService().getAllCategory()
              : CategoryService().searchCategory(searchText) ,
                initialData: [],
              builder: (context , child){
                List<CategoryModel> categoryList = context.watch<List<CategoryModel>>();
               return Expanded(
                 child: GridView.builder(
                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                     crossAxisSpacing: 15,
                     mainAxisSpacing: 15,
                     mainAxisExtent: 300,
                   ),
                   itemCount: categoryList.length,
                   itemBuilder: (BuildContext context, int index) {
                     return GestureDetector(
                       onTap: (){
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>BeveragesScreen(model: categoryList[index],)));
                       },
                       child: CustomCategoryContainer(
                         category: categoryList[index],
                           categoryId: categoryList[index].docId.toString(),
                           image: (categoryList[index].categoryImage != null && categoryList[index].categoryImage!.isNotEmpty)
                               ? categoryList[index].categoryImage!
                               : categoriesList[index % categoriesList.length].categoryImage.toString()  ,
                           title: categoryList[index].categoryName.toString())
                     );
                   },
                 ),
               );
              },
            ),

          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>AddCategoryScreen()));
      },child: Icon(Icons.add),),
    );
  }
}
