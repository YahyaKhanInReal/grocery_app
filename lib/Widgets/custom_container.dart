import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/admin/updateProduct.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_colors.dart';

import '../model/productModel.dart';

class CustomContainer extends StatelessWidget {
  final String image;
  final String title;
  final String? subTitle;
  final double? price;
  final String? productID;
  final ProductModel? product;
  final VoidCallback? onEdit;
  final VoidCallback? onTap;
  final VoidCallback? addToCart;
  final bool? stock;


  const CustomContainer({
    super.key,
    required this.image,
    required this.title,
     this.subTitle,
     this.price,
    this.productID,
    this.product,
    this.onEdit,
    this.onTap,
    this.stock, this.addToCart

  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark ;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 173,
        height: 300,
        decoration: BoxDecoration(
          borderRadius: .circular(15),
          border: Border.all(width: 0.4, color: AppColors.greyColor),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Align(
                alignment: AlignmentGeometry.center,
                child: image.startsWith('http')
                ? Image.network(
                  image,
                  width: 89,
                  height: 79,
                  fit: .cover,
                  errorBuilder: (context , error ,stackTrace) =>
                  Icon(Icons.image_not_supported,size: 50,),
                )
                : Image.asset(image, width: 89,
                  height: 79,
                  fit: .cover,
                errorBuilder: (context , error ,stackTrace) =>
                  Icon(Icons.image_not_supported,size: 50,)
                ,
                ),
              ),
              SizedBox(height: 15),
              Text(
                title,
                style: TextStyle(
                  color: isDark ? Colors.white : AppColors.darkColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              Text(
                "$subTitle , price",
                textAlign: .start,
                style: TextStyle(
                  color: AppColors.greyColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("\$$price",style: TextStyle(
                    color: isDark ? Colors.white : AppColors.darkColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 16
                  ),),
                  FloatingActionButton.small(
                    onPressed: addToCart,
                    backgroundColor: AppColors.primaryColor,
                    elevation: 0,
                    foregroundColor: Colors.white,
                    child: Icon(Icons.add),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  //delete button start
                  if(productID != null)
                    IconButton(onPressed: (){
                      try{
                        ProductService().deleteProduct(
                            productID!
                        );
                      }catch(e){
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(e.toString())));
                      }
                    }, icon: Icon(Icons.delete)),
                    //delete button end

                 if(productID != null)
                   IconButton(onPressed: (){
                      Navigator.push(context,
                      MaterialPageRoute(builder: (context) => UpdateProductScreen(product: product!)));
                   },
                       icon: Icon(Icons.edit)),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                      value: product?.productStock,
                      onChanged: (val)async{
                        await ProductService().markStockProduct(
                            productID!,
                            val!);
                      }),
                  Text(stock == true ? "In Stock!" : "Out of Stock",style: TextStyle(
                    color: stock == true ? Colors.green : Colors.red,
                  ),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
