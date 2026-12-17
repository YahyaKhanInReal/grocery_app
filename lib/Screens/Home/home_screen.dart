import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Screens/Home/product_detail.dart';
import 'package:grocery_app/Screens/admin/add_product.dart';
import 'package:grocery_app/Services/categoryService.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_assets.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_container.dart';
import 'package:grocery_app/Widgets/custom_groceries_row.dart';
import 'package:grocery_app/model/categoryModel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
///images list
class _HomeScreenState extends State<HomeScreen> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";
  List<String> imagesList = [
    AppAssets.slide1Image,
    AppAssets.slide2Image,
    AppAssets.slide2Image,
  ];
 ///Data About productCards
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

  List<CustomContainer> sellingList = [
    CustomContainer(
        image: AppAssets.tomatoImage,
        title: "Bell pepper Red",
        subTitle: "1kg, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.gingerImage,
        title: "Ginger",
        subTitle: "250gram, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.bananaImage,
        title: "Organic Bananas",
        subTitle: "7pcs, Price",
        price: 4.99
    ),
  ];

  List<CustomGroceriesRow> groceriesList = [
    CustomGroceriesRow(
        image: AppAssets.pulsesImage,
        title: "Pulses",
      color: Color(0xffF8A44C)
    ),
    CustomGroceriesRow(
        image: AppAssets.riceImage,
        title: "Rice",
      color: Color(0xff53B175)
    ),
  ];

  List<CustomContainer> lastList = [
    CustomContainer(
        image: AppAssets.beefImage,
        title: "Beef Bone",
        subTitle: "1kg, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.chickenImage,
        title: "Boiler Chicken",
        subTitle: "1kg, Price",
        price: 4.99
    ),
    CustomContainer(
        image: AppAssets.beefImage,
        title: "Beef",
        subTitle: "10kg, Price",
        price: 4.99
    ),
  ];
  int selectedImage = 0;
  Widget _buildProductImage(String? img){
    if(img == null || img.isEmpty || img == 'null'){
      return Container(
        width: 100,
        height: 100,
        color: Colors.grey,
        child: Icon(Icons.image,size: 100,),
      );
    }
    if(img.startsWith('http://') || img.startsWith('https://')){
      return Image.network(
        img,
        width: 100,
        fit: .cover,
        height: 100,
        errorBuilder: (context , stackTrace ,error) => Container(
          width: .infinity,
          height: 100,
          color: Colors.grey,
          child: Icon(Icons.broken_image,size: 100,),
        ),
      );
    }
    return Image.asset(
      img,
      width: 100,
      height: 100,
      fit: .cover,
      errorBuilder: (context , error , stackTrace) => Container(
        width: 100,
        height: 100,
        color: Colors.grey,
        child: Icon(Icons.image_not_supported , size: 100,),
      ),
    );
  }
  @override
  void dispose(){
    super.dispose();
    searchController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark ;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .center,
            children: [ /// top
              SizedBox(height: 40),
              Image.asset(AppAssets.carrotImage, width: 30, height: 30),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    color: Color(0xff4C4F4D),
                    fontWeight: FontWeight.w900,
                  ),
                  Text(
                    "Swat , Pakistan",
                    style: TextStyle(
                      color: Color(0xff4C4F4D),
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                controller: searchController,
                onChanged: (val){
                  searchText = val.trim();
                },
                decoration: InputDecoration(
                  fillColor: Color(0xffF2F3F2),
                  filled: true,
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: searchController.text.isNotEmpty ? IconButton(onPressed: (){
                    searchController.clear();
                    setState(() {
                      searchText = "";
                    });
                  }, icon: Icon(Icons.close)) : null ,
                  hint: Text("Search store",style: TextStyle(
                    color: isDark ? Colors.black : Colors.grey,
                  ),),
                  border: OutlineInputBorder(
                    borderRadius: .circular(16),
                    borderSide: .none,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              ///Middle
              searchText.isEmpty ? CarouselSlider(
                items: imagesList.map((images) {
                  return Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(images),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: .circular(16)
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  enlargeCenterPage: true,
                  height: 150,
                  viewportFraction: 0.8,
                  autoPlay: true,
                  onPageChanged: (index, reason) {
                    setState(() {
                      selectedImage = index;
                    });
                  },
                ),
              ) :  SizedBox(),
              SizedBox(height: 25,),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("Exclusive Offer",style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 24,
                    color: isDark ? Colors.white : AppColors.darkColor
                  ),),
                  TextButton(onPressed: (){}, child: Text("See all",style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500
                  ),))
                ],
              ),
              SizedBox(height: 10,),
              StreamProvider<List<ProductModel>>.value(
                value: searchText.isEmpty ?
                ProductService().getAllExclusiveProduct()
                : ProductService().searchProduct(searchText) ,
                initialData: [],
                builder: (context , child){
                  List<ProductModel> productList = context.watch<List<ProductModel>>();
                  return SizedBox(
                    height: 330,
                    child: ListView.builder(
                        itemCount: productList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index){
                          return Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: GestureDetector(
                              onTap: (){
                                // Navigator.push(context,
                                //     MaterialPageRoute(builder: (context)=> ProductDetailScreen())
                                // );
                              },
                              child: CustomContainer(
                                addToCart: ()async{
                                 await ProductService().getAddToCart(
                                      userID: "07",
                                      productID: productList[index].docId.toString()).then((val){
                                     ScaffoldMessenger.of(context)
                                     .showSnackBar(SnackBar(content: Text("Item added to Cart")));
                                  });
                                },
                                stock: productList[index].productStock,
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

              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("Best Selling",style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 24,
                      color: isDark ? Colors.white : AppColors.darkColor
                  ),),
                  TextButton(onPressed: (){}, child: Text("See all",style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                  ),))
                ],
              ),
              SizedBox(height: 10,),
              StreamProvider<List<ProductModel>>.value(
                value:
                searchText.isEmpty ?
                ProductService().getAllBestSellingProduct() : ProductService().searchProduct(searchText),
                initialData: [],
                builder: (context , child){
                  List<ProductModel> productList = context.watch<List<ProductModel>>();
                  return SizedBox(
                    height: 330,
                    child: ListView.builder(
                        itemCount: productList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index){
                          return Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: GestureDetector(
                              onTap: (){
                                // Navigator.push(context,
                                //     MaterialPageRoute(builder: (context)=> ProductDetailScreen())
                                // );
                              },
                              child: CustomContainer(
                                  addToCart: ()async{
                                    await ProductService().getAddToCart(
                                        userID: "07",
                                        productID: productList[index].docId.toString()).then((val){
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text("Item added to Cart")));
                                    });
                                  },
                                  stock: productList[index].productStock,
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
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("Groceries",style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 24,
                      color: isDark ? Colors.white : AppColors.darkColor
                  ),),
                  TextButton(onPressed: (){}, child: Text("See all",style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                  ),))
                ],
              ),
              SizedBox(height: 10,),
              StreamProvider.value(
                  value: CategoryService().getAllCategory(),
                  initialData: [CategoryModel()],
                builder: (context , child){
                    List<CategoryModel> categoryList = context.watch<List<CategoryModel>>() ;
                    return  SizedBox(
                      height: 125,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categoryList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Container(
                              width: 248,
                              height: 105,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Color(0xffF8A44C).withOpacity(0.2),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: .circular(12),
                                    child: _buildProductImage(categoryList[index].categoryImage.toString()),
                                  ),
                                  const SizedBox(width: 18),
                                  Text(
                                    categoryList[index].categoryName.toString(),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      color: isDark ? Colors.white : const Color(0xff3E423F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                },
              ),

              SizedBox(height: 10,),
              StreamProvider<List<ProductModel>>.value(
                value:
                searchText.isEmpty ?
                ProductService().getAllProduct() : ProductService().searchProduct(searchText),
                initialData: [],
                builder: (context , child){
                  List<ProductModel> productList = context.watch<List<ProductModel>>();
                  return SizedBox(
                    height: 330,
                    child: ListView.builder(
                        itemCount: productList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index){
                          return Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: GestureDetector(
                              onTap: (){
                                // Navigator.push(context,
                                //     MaterialPageRoute(builder: (context)=> ProductDetailScreen())
                                // );
                              },
                              child: CustomContainer(
                                  addToCart: ()async{
                                    await ProductService().getAddToCart(
                                        userID: "07",
                                        productID: productList[index].docId.toString()).then((val){
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(content: Text("Item added to Cart")));
                                    });
                                  },
                                  stock: productList[index].productStock,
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

            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> AddProductScreen())
        );
      }),
    );
  }
}
