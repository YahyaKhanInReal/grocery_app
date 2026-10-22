import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Home/product_detail.dart';
import 'package:grocery_app/Services/categoryService.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Widgets/custom_container.dart';
import 'package:grocery_app/model/categoryModel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:provider/provider.dart';
import '../../Widgets/custom_appbar.dart';

class BeveragesScreen extends StatefulWidget {
  final CategoryModel model;
  const BeveragesScreen({super.key, required this.model});

  @override
  State<BeveragesScreen> createState() => _BeveragesScreenState();
}

class _BeveragesScreenState extends State<BeveragesScreen> {
  List<CustomContainer> exclusiveList = [
    CustomContainer(
        image: AppAssets.bananaImage,
        title: "Organic Bananas",
        subTitle: "7pcs, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.bananaImage,
        title: "Organic Bananas",
        subTitle: "7pcs, Price",
        price: 4.99
    ),

  ];
  List<CustomContainer> beveragesList = [
    CustomContainer(
        image: AppAssets.cokeImage,
        title: "Diet Coke",
        subTitle: "355ml, Price",
        price: 1.99
    ),
    CustomContainer(
        image: AppAssets.spriteImage,
        title: "Sprite Can",
        subTitle: "355ml, Price",
        price: 2.99
    ),CustomContainer(
        image: AppAssets.appleJuiceImage,
        title: "Apple Juice",
        subTitle: "3litre, Price",
        price: 14.99
    ),
    CustomContainer(
        image: AppAssets.orangeJuiceImage,
        title: "Orange Juice",
        subTitle: "3litre, Price",
        price: 12.99
    ),
    CustomContainer(
        image: AppAssets.cocaColaImage,
        title: "CocaCola Can",
        subTitle: "355ml, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.pepsiImage,
        title: "Pepsi Can",
        subTitle: "355ml, Price",
        price: 3.99
    ),


  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:PreferredSize(preferredSize: Size.fromHeight(50),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomAppBar(
                title: "${widget.model.categoryName}",
                leading: IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back)),
                icon: Image.asset(AppAssets.filterIcon,width: 16,height: 17,),
              ),
            )),
      body:  StreamProvider<List<ProductModel>>.value(
        value: ProductService().getProductByCategoryId(widget.model.docId.toString()),
        initialData: [],
        builder: (context , child){
          List<ProductModel> productList = context.watch<List<ProductModel>>();
          return SizedBox(
            height: 290,
            child: ListView.builder(
                itemCount: productList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index){
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GestureDetector(
                      onTap: (){
                        // Navigator.push(context,
                            // MaterialPageRoute(builder: (context)=> BeveragesScreen(model: null,))
                        // );
                      },
                      child: CustomContainer(
                          onTap: (){
                            Navigator.push(context,MaterialPageRoute(builder: (context) => ProductDetailScreen(model: productList[index],)));
                          },
                          product: productList[index],
                          productID : productList[index].docId.toString() ,
                          image:(productList[index].productImage != null && productList[index].productImage!.isNotEmpty)
                              ? productList[index].productImage!
                              : exclusiveList[index % exclusiveList.length].image.toString() ,
                          title: productList[index].productName.toString(),
                          subTitle: productList[index].productWeight.toString(),
                          price: double.parse(productList[index].productPrice.toString())),
                    ),
                  );
                }),
          );
        },
      ),
      
      
    );
  }
}
