import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Services/categoryService.dart';
import 'package:grocery_app/Services/cloudinaryService.dart';
import 'package:grocery_app/Services/productService.dart';
import 'package:grocery_app/Utils/app_colors.dart';
import 'package:grocery_app/Widgets/custom_appbar.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/categoryModel.dart';
import 'package:grocery_app/model/productModel.dart';
import 'package:image_picker/image_picker.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController detailsController = TextEditingController();
  TextEditingController nutritionController = TextEditingController();
  List<CategoryModel> categoryList = [];
  CategoryModel? selectedCategory;
  bool isLoading = false;
  XFile? selectedImage;
  bool isBestSelling = false;
  bool isExclusive = false;

  @override
  void initState() {
    super.initState();
    CategoryService().getCategory().then((value) {
      setState(() {
        categoryList = value;
      });
    });
  }

  void _showImagePickerOption(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height / 5,
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      Navigator.pop(context);
                      final img = await CloudinaryService.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (img != null) {
                        setState(() {
                          selectedImage = img;
                        });
                      }
                    },
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.image, size: 50),
                        SizedBox(height: 5),
                        Text("Gallery"),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      Navigator.pop(context);
                      final img = await CloudinaryService.pickImage(
                        source: ImageSource.camera,
                      );
                      if (img != null) {
                        setState(() {
                          selectedImage = img;
                        });
                      }
                    },
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.camera_alt, size: 50),
                        SizedBox(height: 5),
                        Text("Camera"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Product"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              GestureDetector(
                onTap: () => _showImagePickerOption(context),
                child: Container(
                  alignment: .center,
                  width: .infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    border: .all(color: Colors.grey, width: 1),
                  ),
                  child: selectedImage != null
                      ? ClipRRect(
                          borderRadius: .circular(20),
                          child: kIsWeb
                              ? Image.network(selectedImage!.path, fit: .cover)
                              : Image.file(
                                  File(selectedImage!.path),
                                  fit: .cover,
                                ),
                        )
                      : Column(
                          crossAxisAlignment: .center,
                          mainAxisAlignment: .center,
                          children: [
                            Icon(Icons.add_a_photo, size: 50),
                            SizedBox(height: 10),
                            Text("Tap to Add Image"),
                          ],
                        ),
                ),
              ),

              SizedBox(height: 20),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Enter product name",
                  labelText: "Product Name",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: priceController,
                decoration: InputDecoration(
                  hintText: "Enter product Price",
                  labelText: "Product Price",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: weightController,
                decoration: InputDecoration(
                  hintText: "Enter product Weight",
                  labelText: "Product Weight",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: detailsController,
                decoration: InputDecoration(
                  hintText: "Enter product Details",
                  labelText: "Product Details",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: nutritionController,
                decoration: InputDecoration(
                  hintText: "Enter product Nutrition",
                  labelText: "Product Nutrition",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.3,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField(
                hint: Text("Select Category"),
                items: categoryList.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.categoryName.toString()),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    selectedCategory = val;
                  });
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                          value: isExclusive,
                          onChanged: (val){
                            setState(() {
                              isExclusive = val ?? false ;
                            });
                          }),
                      Text("Exclusive Product")
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                          value: isBestSelling,
                          onChanged: (val){
                            setState(() {
                              isBestSelling = val ?? false ;
                            });
                          }),
                      Text("Best Selling Product")
                    ],
                  )
                ],
              ),
              SizedBox(height: 20),
              isLoading
                  ? Center(child: CircularProgressIndicator())
                  : CustomButton("Add Product", () async {
                      try {
                        setState(() {
                          isLoading = true;
                        });
                        String? imageURL;
                        if (selectedImage != null) {
                          imageURL = await CloudinaryService.uploadImage(
                            selectedImage!,
                          );
                          if (imageURL == null) {
                            throw Exception(
                              "Failed to upload image to Cloudinary",
                            );
                          }
                        }
                        await ProductService()
                            .createProduct(
                              ProductModel(
                                categoryId: selectedCategory!.docId.toString(),
                                productName: nameController.text,
                                productPrice: double.parse(
                                  priceController.text,
                                ),
                                productDetails: detailsController.text,
                                productNutrition: int.parse(
                                  nutritionController.text,
                                ),
                                productWeight: weightController.text,
                                productImage: imageURL,
                                productStock: true,
                                exclusiveOffer: isExclusive,
                                bestSelling: isBestSelling,
                                createdAt:
                                    DateTime.now().millisecondsSinceEpoch,
                              ),

                            )
                            .then((value) {
                              setState(() {
                                isLoading = false;
                                if (!mounted) return;
                              });
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: Text("Added Successfully"),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          Navigator.pop(context);
                                        },
                                        child: Text("Back to Home"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            });
                      } catch (e) {
                        setState(() {
                          isLoading = false;
                          if (!mounted) return;
                        });
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(e.toString())));
                      }
                    }),
            ],
          ),
        ),
      ),
    );
  }
}
