import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Services/categoryService.dart';
import 'package:grocery_app/Widgets/custom_button.dart';
import 'package:grocery_app/model/categoryModel.dart';
import 'package:image_picker/image_picker.dart';

import '../../Services/cloudinaryService.dart';

class UpdateCategoryScreen extends StatefulWidget {
  final CategoryModel category;
  const UpdateCategoryScreen({super.key,required this.category});

  @override
  State<UpdateCategoryScreen> createState() => _UpdateCategoryScreenState();
}

class _UpdateCategoryScreenState extends State<UpdateCategoryScreen> {
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  XFile? selectedImage;
  String? currentImageUrl;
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
  void initState(){
    super.initState();
    nameController = TextEditingController(text: widget.category.categoryName ?? "");
    currentImageUrl = widget.category.categoryImage;
  }
  @override
  void dispose(){
    super.dispose();
    nameController.dispose();
  }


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
      appBar: AppBar(title: Text("Update Category"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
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
                child: _buildImagePreview(),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(hintText: "Update Category name"),
            ),
            SizedBox(height: 20),
            isLoading
                ? Center(child: CircularProgressIndicator())
                : CustomButton("Update Category", () async {
              try {
                setState(() {
                  isLoading = true;
                });
                String? imageURL = currentImageUrl;
                if (selectedImage != null) {
                  final uploadURL = await CloudinaryService.uploadImage(
                    selectedImage!,
                  );
                  if (uploadURL == null) {
                    throw Exception(
                      "Failed to upload image to Cloudinary",
                    );
                  }
                  imageURL = uploadURL;
                }
                await CategoryService()
                    .updateCategory(
                  CategoryModel(
                    docId: widget.category.docId,
                    categoryName: nameController.text,
                    categoryImage: imageURL,
                    createdAt: DateTime.now().millisecondsSinceEpoch,
                    stock: true,
                  ),
                ).then((value) {
                  setState(() {
                    isLoading = false;
                    if (!mounted) return;
                  });
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Updated Successfully"),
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
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(e.toString())));
              }
            }),
          ],
        ),
      ),
    );
  }
}
