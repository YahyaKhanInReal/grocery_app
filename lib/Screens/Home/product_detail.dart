import 'package:flutter/material.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/productModel.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel model;
  const ProductDetailScreen({super.key,required this.model});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  bool isShowDetail = false;
  bool isShowNutrition = false;
  late bool isFavorite;
  late bool isExclusive;
  late bool isBestSelling;

  void initState(){
    super.initState();
    isBestSelling = widget.model.bestSelling ?? false;
    isExclusive = widget.model.exclusiveOffer ?? false;
    isFavorite = widget.model.favorite?.contains("07") ?? false;
  }

  void _increaseQuantity(){
    setState((){
      quantity++;
    });
  }
  void _decreaseQuantity(){
    if(quantity > 1){
      setState((){
        quantity--;
        });
    }}

  Widget _buildProductImage(String? img){
    if(img == null || img.isEmpty || img == 'null'){
      return Container(
        width: .infinity,
        height: 340,
        color: Colors.grey,
        child: Icon(Icons.image,size: 100,),
      );
    }
    if(img.startsWith('http://') || img.startsWith('https://')){
      return Image.network(
        img,
        width: .infinity,
        fit: .cover,
        height: 340,
        errorBuilder: (context , stackTrace ,error) => Container(
          width: .infinity,
          height: 340,
          color: Colors.grey,
          child: Icon(Icons.broken_image,size: 100,),
        ),
      );
    }
    return Image.asset(
      img,
      width: .infinity,
      height: 340,
      fit: .cover,
      errorBuilder: (context , error , stackTrace) => Container(
        width: .infinity,
        height: 340,
        color: Colors.grey,
        child: Icon(Icons.image_not_supported , size: 100,),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final double totalPrice = widget.model.productPrice! * quantity;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(16),
                  color: Color(0xffF2F3F2),
                ),
                child: Stack(
                  children: [
                   ClipRRect(
                     borderRadius: .circular(20),
                     child: _buildProductImage(widget.model.productImage),
                   ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          IconButton(onPressed: (){
                            Navigator.pop(context);
                          }, icon: Icon(Icons.arrow_back_ios)),
                          Icon(Icons.ios_share_outlined),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                dense: true,
                title: Text(
                  "${widget.model.productName}",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                subtitle: Text(
                  "${widget.model.productWeight}, Price",
                  style: TextStyle(color: AppColors.greyColor),
                ),
                trailing:  IconButton(
                  onPressed: () async {
                    final String userId = "08";
                    final String? docId = widget.model.docId;
                    if (docId == null || docId.isEmpty) return;

                    final bool previousStatus = isFavorite;
                    setState(() {
                      isFavorite = !isFavorite;
                    });

                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      if (previousStatus) {
                        await ProductService().getRemoveFromFavorite(
                          userID: userId,
                          productID: docId,
                        );
                      } else {
                        await ProductService().getAddToFavorite(
                          userID: userId,
                          productID: docId,
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        setState(() {
                          isFavorite = previousStatus;
                        });
                        messenger.showSnackBar(
                          SnackBar(content: Text("Error updating favorite: $e")),
                        );
                      }
                    }
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : null,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10
                ),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(onPressed: (){
                          _decreaseQuantity();
                        }, icon: Icon(Icons.remove)),

                        SizedBox(width: 10),

                        Container(
                          decoration: BoxDecoration(
                            borderRadius: .circular(8),
                            border: Border.all(
                              width: 0.3,
                              color: AppColors.greyColor,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            child: Text(
                              "$quantity",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),
                        IconButton(onPressed: (){
                          _increaseQuantity();
                        }, icon:  Icon(Icons.add, color: AppColors.primaryColor),)

                      ],
                    ),
                    Text(
                      "\$$totalPrice",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                child: Divider(height: 1,),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16
                ),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Product Detail",style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900
                    ),),
                    IconButton(onPressed: (){
                      setState(() {
                        isShowDetail = !isShowDetail;
                      });
                    }, icon: Icon(isShowDetail ? Icons.keyboard_arrow_down_sharp : Icons.keyboard_arrow_right), )

                  ],
                ),
              ),
              if(isShowDetail == true)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6
                ),
                child: Text(
                  "${widget.model.productDetails}",style:
                  TextStyle(color: AppColors.greyColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                child: Divider(height: 1,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Nutritions",style:
                    TextStyle(fontSize: 18,fontWeight: FontWeight.w900),),
                    Row(
                      children: [
                        Text("${widget.model.productNutrition}g",style:TextStyle(
                          backgroundColor: AppColors.greyColor.withOpacity(0.4),
                          fontSize: 12,
                        ),),
                        SizedBox(width: 10,),
                        IconButton(onPressed: (){
                          setState(() {
                            isShowNutrition = !isShowNutrition;
                          });
                        }, icon: Icon(isShowNutrition ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right),)

                      ],
                    )
                  ],
                ),
              ),
              if(isShowNutrition == true)
              Text("This is just dummy nutrition text"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                child: Divider(height: 1,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Review",style:
                    TextStyle(fontSize: 18,fontWeight: FontWeight.w900),),
                    Row(
                      children: [
                        Image.asset(AppAssets.starsImage,width: 70,),
                        SizedBox(width: 10,),
                        Icon(Icons.keyboard_arrow_right)
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                            value: isExclusive,
                            onChanged: (val)async{
                              final newValue = val ?? false;
                              setState(() {
                                isExclusive = newValue  ;
                              });
                              await ProductService().markExclusiveProduct(
                                  widget.model.docId.toString(),
                                  newValue);
                            }),
                        Text("Exclusive Product")
                      ],
                    ),
                    Row(
                      children: [
                        Checkbox(
                            value: isBestSelling,
                            onChanged: (val)async{
                              final newValue = val ?? false;
                              setState(() {
                                isBestSelling = newValue ;
                              });
                              await ProductService().markBestSellingProduct(
                                  widget.model.docId.toString(),
                                  newValue);
                            }),
                        Text("Best Selling ")
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 20),
              CustomButton("Add to Basket", (){})
            ],
          ),
        ),
      ),);

  }
}
