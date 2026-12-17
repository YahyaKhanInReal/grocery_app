import 'package:flutter/material.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/favoritemodel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:provider/provider.dart';

import '../../Widgets/custom_appbar.dart';

class MyCartScreen extends StatefulWidget {
  final ProductModel? model;
  const MyCartScreen({super.key, this.model});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  Map<String, int> productQuantities = {};
  double totalCart = 0;

  void increaseQuantity(String productID) {
    setState(() {
      productQuantities[productID] =
          (productQuantities[productID] ?? 1) + 1;
    });
  }

  void decreaseQuantity(String productID) {
    int quantity = productQuantities[productID] ?? 1;

    if (quantity > 1) {
      setState(() {
        productQuantities[productID] = quantity - 1;
      });
    }
  }
  Widget _buildProductImage(String? img){
    if(img == null || img.isEmpty || img == 'null'){
      return Container(
        width: 70,
        height: 65,
        color: Colors.grey,
        child: Icon(Icons.image,size: 65,),
      );
    }
    if(img.startsWith('http://') || img.startsWith('https://')){
      return Image.network(
        img,
        width: 70,
        fit: .cover,
        height: 65,
        errorBuilder: (context , stackTrace ,error) => Container(
          width: .infinity,
          height: 65,
          color: Colors.grey.withOpacity(0.3),
          child: Icon(Icons.broken_image,size: 70,),
        ),
      );
    }
    return Image.asset(
      img,
      width: .infinity,
      height: 65,
      fit: .cover,
      errorBuilder: (context , error , stackTrace) => Container(
        width: 70,
        height: 65,
        color: Colors.grey.withOpacity(0.3),
        child: Icon(Icons.image_not_supported , size: 70,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: Column(
          children: [
            CustomAppBar(title: "My Cart",leading: Text(""),),
            SizedBox(height: 10),
            Divider(height: 1),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StreamProvider.value(
                value: ProductService().getMyCartProducts("07"),
                initialData: [ProductModel()],
              builder: (context , child){
                  List<ProductModel> cartList = context.watch<List<ProductModel>>();
                   totalCart = 0;
                  for(var product in cartList){
                    String id = product.docId.toString();
                    int qty = productQuantities[id] ?? 1;
                    totalCart += product.productPrice! * qty;
                  }
                  return  Expanded(
                    child: ListView.builder(
                      itemCount: cartList.length,
                      itemBuilder: (context, index) {
                        String productID = cartList[index].docId.toString();
                        int productQuantity = productQuantities[productID] ?? 1 ;
                        double totalPrice = productQuantity * cartList[index].productPrice! ;
                        return Column(
                          children: [
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                 ClipRRect(
                                   borderRadius: .circular(16),
                                   child: _buildProductImage(cartList[index].productImage),
                                 ),

                                  SizedBox(width: 15),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          cartList[index].productName.toString(),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),

                                        SizedBox(height: 5),

                                        Text(
                                          cartList[index].productWeight.toString(),
                                          style: TextStyle(
                                            color: AppColors.greyColor,
                                          ),
                                        ),

                                        SizedBox(height: 10),

                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: (){
                                                  decreaseQuantity(productID);
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        width: 0.3,
                                                        color: AppColors.greyColor
                                                    ),
                                                    borderRadius: .circular(8)
                                                ),
                                                child: Icon(Icons.remove),
                                              ),
                                            ),

                                            SizedBox(width: 10),

                                            Text((productQuantities[productID] ?? 1).toString(),style:
                                            TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w800
                                            ),),

                                            SizedBox(width: 10),

                                            InkWell(
                                              onTap: (){
                                                increaseQuantity(productID);
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: .circular(8),
                                                    border: Border.all(
                                                        width: 0.3,
                                                        color: AppColors.greyColor
                                                    )
                                                ),
                                                child: Icon(
                                                  Icons.add,
                                                  color: AppColors.primaryColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(width: 10),

                                  Column(
                                    children: [
                                      InkWell(
                                          onTap : ()async{
                                            await ProductService().getRemoveFromCart(
                                                userID: "07", productID:cartList[index].docId.toString() );
                                          },
                                          child: Icon(Icons.close,color: AppColors.greyColor,)),

                                      SizedBox(height: 15),

                                      Text(
                                        "\$$totalPrice",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20,),
                            Divider(
                              height: 1,
                              color: AppColors.greyColor.withOpacity(0.3),
                            ),

                          ],
                        );
                      },
                    ),
                  );
              },
            ),

            CustomButton("Go to CheckOut",(){
              showModalBottomSheet(
                isDismissible: false,
                context: context,
                builder: (BuildContext context) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text("Checkout",style: TextStyle(
                                color: AppColors.darkColor,
                                fontWeight: FontWeight.w900,
                                fontSize: 24
                            ),),
                            IconButton(onPressed: (){
                              Navigator.pop(context);
                            },
                                icon: Icon(Icons.close,color: AppColors.darkColor))
                          ],
                        ),
                        SizedBox(height: 20,),
                        Divider(thickness: 0.6,
                          color: AppColors.greyColor.withOpacity(0.4),
                        ),
                        ListTile(
                          contentPadding: .all(0),
                          horizontalTitleGap: 0,
                          title: Text("Delivery",style: TextStyle(
                              color: AppColors.greyColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700
                          ),),
                          trailing: Row(
                            mainAxisSize: .min,
                            children: [
                              Text("Select Method",style: TextStyle(
                                  color: AppColors.darkColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900
                              ),),
                              SizedBox(width: 6,),
                              Icon(Icons.arrow_forward_ios,size: 16,color: AppColors.darkColor),
                            ],
                          ),
                        ),
                        Divider(thickness: 0.6,
                          color: AppColors.greyColor.withOpacity(0.3),
                        ),
                        ListTile(
                          contentPadding: .all(0),
                          horizontalTitleGap: 0,
                          title: Text("Payment",style: TextStyle(
                              color: AppColors.greyColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700
                          ),),
                          trailing: Row(
                            mainAxisSize: .min,
                            children: [
                              Image.asset(AppAssets.paymentIconImage,width: 21,height: 16,),
                              SizedBox(width: 6,),
                              Icon(Icons.arrow_forward_ios,size: 16,color: AppColors.darkColor),
                            ],
                          ),
                        ),
                        Divider(thickness: 0.6,
                          color: AppColors.greyColor.withOpacity(0.3),
                        ),
                        ListTile(
                          contentPadding: .all(0),
                          horizontalTitleGap: 0,
                          title: Text("Promo Code",style: TextStyle(
                              color: AppColors.greyColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700
                          ),),
                          trailing: Row(
                            mainAxisSize: .min,
                            children: [
                              Text("Pick Discount",style: TextStyle(
                                  color: AppColors.darkColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900
                              ),),
                              SizedBox(width: 6,),
                              Icon(Icons.arrow_forward_ios,
                                size: 16,color: AppColors.darkColor,),
                            ],
                          ),
                        ),
                        Divider(thickness: 0.6,
                          color: AppColors.greyColor.withOpacity(0.3),
                        ),
                        ListTile(
                          contentPadding: .all(0),
                          horizontalTitleGap: 0,
                          title: Text("Total Cost",style: TextStyle(
                              color: AppColors.greyColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700
                          ),),
                          trailing: Row(
                            mainAxisSize: .min,
                            children: [
                              Text("\$$totalCart",style: TextStyle(
                                  color: AppColors.darkColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900
                              ),),
                              SizedBox(width: 6,),
                              Icon(Icons.arrow_forward_ios,size: 16,color: AppColors.darkColor),
                            ],
                          ),
                        ),
                        Divider(thickness: 0.6,
                          color: AppColors.greyColor.withOpacity(0.3),
                        ),
                        Text("By placing an order you agree to our",style: TextStyle(
                          color: AppColors.greyColor,
                          fontWeight: FontWeight.w700,
                        ),),
                        RichText(text: TextSpan(
                            children: [
                              TextSpan(
                                  text: "Terms",style: TextStyle(
                                  color: AppColors.darkColor,
                                  fontWeight: FontWeight.w900
                              )
                              ),
                              TextSpan(
                                  text: " and"
                              ),
                              TextSpan(
                                  text: " Conditions" , style: TextStyle(
                                  color: AppColors.darkColor,
                                  fontWeight: FontWeight.w900
                              )
                              ),
                            ]
                        )),
                        SizedBox(height: 26,),
                        Align(
                            alignment: AlignmentGeometry.center,
                            child: CustomButton("Place Order", (){
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (BuildContext context) {
                                  return Dialog(
                                    child: Container(
                                      width: 365,
                                      height: 550,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: .circular(18)
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Column(
                                          children: [
                                            Align(
                                                alignment: .topStart,
                                                child: GestureDetector(
                                                    onTap: (){
                                                      Navigator.pop(context);
                                                    },
                                                    child: Icon(Icons.close))),
                                            Image.asset(AppAssets.dialogImage , width: 222, height: 222,),
                                            SizedBox(height: 30,),
                                            Text("Oops! Orders Failed",style: TextStyle(
                                                fontSize: 28,
                                                color: AppColors.darkColor,
                                                fontWeight: FontWeight.w800
                                            ),),
                                            SizedBox(height: 10,),
                                            Text("Something went wrong.",style: TextStyle(
                                              fontSize: 16,
                                              color: AppColors.greyColor,
                                              fontWeight: FontWeight.w800,
                                            ),),
                                            SizedBox(height: 30,),
                                            CustomButton("Please Try Again", (){}),
                                            SizedBox(height: 15,),
                                            TextButton(onPressed: (){
                                              Navigator.pop(context);
                                            } , child: Text("Back to Home",style: TextStyle(
                                                color: AppColors.darkColor,
                                                fontWeight: FontWeight.w900,
                                                fontSize: 18
                                            ),))
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },);
                            }))
                      ],
                    ),
                  );
                },
              );
            })
          ],
        ),
      ),
    );
  }
}

