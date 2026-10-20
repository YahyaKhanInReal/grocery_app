import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Services/cloudinaryService.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_appbar.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProductScreen extends StatefulWidget {
  final ProductModel product;
  const UpdateProductScreen({super.key, required this.product});

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController detailsController = TextEditingController();
  TextEditingController nutritionController = TextEditingController();
  bool isLoading = false;
  XFile? selectedImage;
  String? currentImageUrl;

  @override
  void initState(){
    super.initState();
    nameController = TextEditingController(text: widget.product.productName ?? '');
    priceController = TextEditingController(text: widget.product.productPrice?.toString() ?? '');
    weightController = TextEditingController(text: widget.product.productWeight ?? '');
    detailsController = TextEditingController(text: widget.product.productDetails ?? '');
    nutritionController = TextEditingController(text: widget.product.productNutrition?.toString() ?? '');
    currentImageUrl = widget.product.productImage;
  }

  @override
  void dispose(){
    super.dispose();
    nameController.dispose();
    priceController.dispose();
    weightController.dispose();
    nutritionController.dispose();
    detailsController.dispose();
  }


  void _showImagePickerOption(BuildContext context){
    showModalBottomSheet(context: context, builder: (BuildContext context){
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height / 5,
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Expanded(child: InkWell(
                onTap: ()async{
                  Navigator.pop(context);
                  final img = await CloudinaryService.pickImage(source: ImageSource.gallery);
                  if(img != null){
                    setState(() {
                      selectedImage = img;
                    });
                  }
                },
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.image , size: 50,),
                    SizedBox(height: 5,),
                    Text("Gallery")
                  ],
                ),
              )),
              Expanded(child: InkWell(
                onTap: ()async{
                  Navigator.pop(context);
                  final img = await CloudinaryService.pickImage(source: ImageSource.camera);
                  if(img != null){
                    setState(() {
                      selectedImage = img;
                    });
                  }
                },
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(Icons.camera_alt , size: 50,),
                    SizedBox(height: 5,),
                    Text("Camera")
                  ],
                ),
              )),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget _buildImagePreview() {
    if (selectedImage != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: kIsWeb
            ? Image.network(selectedImage!.path, fit: BoxFit.cover)
            : Image.file(File(selectedImage!.path), fit: BoxFit.cover),
      );
    } else if (currentImageUrl != null && currentImageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: currentImageUrl!.startsWith('http')
            ? Image.network(
          currentImageUrl!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.broken_image, size: 50),
        )
            : Image.asset(
          currentImageUrl!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.image, size: 50),
        ),
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
          SizedBox(height: 8),
          Text("Tap to change product image"),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Update Product"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              GestureDetector(
                onTap: () => _showImagePickerOption(context),
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: _buildImagePreview(),
                ),
              ),

              SizedBox(height: 20,),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                    hintText: "Enter product name",
                    labelText: "Product Name",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 0.3,
                          color: AppColors.greyColor,
                        )
                    )
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: priceController,
                decoration: InputDecoration(hintText: "Enter product Price",labelText: "Product Price", border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    )
                )),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: weightController,
                decoration: InputDecoration(hintText: "Enter product Weight",labelText: "Product Weight", border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    )
                )),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: detailsController,
                decoration: InputDecoration(hintText: "Enter product Details",labelText: "Product Details", border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    )
                )),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: nutritionController,
                decoration: InputDecoration(hintText: "Enter product Nutrition",labelText: "Product Nutrition", border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    )
                )),
              ),
              SizedBox(height: 20),

              isLoading ? Center(child: CircularProgressIndicator(),)
                  : CustomButton("Update Product", () async {
                try {
                  setState(()  {
                    isLoading = true ;
                  });
                  String? imageURL = currentImageUrl;
                  if(selectedImage != null){
                   final uploadedUrl = await CloudinaryService.uploadImage(selectedImage!);
                    if(uploadedUrl == null){
                      throw Exception( "Failed to upload image to Cloudinary");
                    }
                    imageURL = uploadedUrl;
                  }
                  await ProductService().updateProduct(
                    ProductModel(
                      docId: widget.product.docId,
                      productName: nameController.text,
                      productPrice: double.parse(priceController.text),
                      productDetails: detailsController.text,
                      productNutrition: int.parse(nutritionController.text),
                      productWeight: weightController.text,
                      productImage: imageURL,
                      productStock: widget.product.productStock ?? true,
                      createdAt: DateTime.now().millisecondsSinceEpoch,
                    ),
                  ).then((value){
                    setState(() {
                      isLoading = false;
                      if (!mounted) return;
                    });
                    showDialog(context: context, builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Updated Successfully"),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }, child: Text("Back to Home"))
                        ],
                      );
                    },);
                  });
                } catch (e) {
                  setState(() {
                    isLoading = false;
                    if (!mounted) return;
                  });
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
