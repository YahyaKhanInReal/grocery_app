import 'package:flutter/material.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/favoritemodel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:provider/provider.dart';
import '../../Widgets/custom_appbar.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  Widget _buildProductImage(String? img){
    if(img == null || img.isEmpty || img == 'null'){
      return Container(
        width: 70,
        height: 70,
        color: Colors.grey,
        child: Icon(Icons.image,size: 50,),
      );
    }
    if(img.startsWith('http://') || img.startsWith('https://')){
      return Image.network(
        img,
        width: 70,
        fit: .cover,
        height: 70,
        errorBuilder: (context , stackTrace ,error) => Container(
          width: 70,
          height: 70,
          color: Colors.grey,
          child: Icon(Icons.broken_image,size: 50,),
        ),
      );
    }
    return Image.asset(
      img,
      width: .infinity,
      height: 70,
      fit: .cover,
      errorBuilder: (context , error , stackTrace) => Container(
        width: .infinity,
        height: 70,
        color: Colors.grey,
        child: Icon(Icons.image_not_supported , size: 50,),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark ;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: Column(
          children: [
            CustomAppBar(title: "Favorites",leading: Text("")),
            SizedBox(height: 10,),
            Divider(height: 1,)
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            StreamProvider.value(
                value: ProductService().getMyFavoriteProducts("08"),
                  initialData: [ProductModel()],
              builder: (context , child){
                  List<ProductModel> favoriteList = context.watch<List<ProductModel>>();
                  return  Expanded(
                    child: ListView.builder(
                        itemCount: favoriteList.length,
                        itemBuilder: (BuildContext context , int index){
                          return Column(
                            children: [
                              ListTile(
                                leading:ClipRRect(
                                  borderRadius: .circular(16),
                                  child: _buildProductImage(favoriteList[index].productImage),
                                ),
                                title:Text(favoriteList[index].productName.toString(),style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: isDark ? Colors.white : AppColors.darkColor
                                ),),
                                subtitle:Text(favoriteList[index].productWeight.toString(),style: TextStyle(
                                    color: AppColors.greyColor
                                ),) ,
                                trailing: Row(
                                  mainAxisSize: .min,
                                  children: [
                                    Text("\$${favoriteList[index].productPrice}",style:
                                    TextStyle(
                                        fontSize: 16,
                                        fontWeight:FontWeight.w900,
                                        color: isDark ? Colors.white : AppColors.darkColor
                                    ),),
                                    SizedBox(width: 6,),
                                    Icon(Icons.arrow_forward_ios,
                                      size: 18,
                                      color: isDark ? Colors.white : AppColors.darkColor,
                                      fontWeight: FontWeight.w800,)
                                  ],
                                ),
                                contentPadding: EdgeInsets.all(10),
                                horizontalTitleGap: 25,
                              ),
                              Divider(color: AppColors.greyColor.withOpacity(0.6),thickness: 1,)
                            ],
                          );
                        }),
                  );
              },
            ),

            CustomButton("Add all to Cart", (){})
          ],
        ),
      ),
    );
  }
}
