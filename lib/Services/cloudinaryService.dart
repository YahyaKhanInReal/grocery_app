import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CloudinaryService {

  static const String cloudName = 'a2lf71is';
  static const String uploadPreset= 'grocery-app';

  //Pick an Image
  static Future<XFile?> pickImage({ImageSource source = ImageSource.gallery}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    return image;
  }

  //Upload an XFile
  static Future<String?> uploadImage(XFile imageFile)async{
    try{
      final url = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');

      final request = http.MultipartRequest('POST', url)
      ..fields['upload_preset'] = uploadPreset;

      final bytes = await imageFile.readAsBytes();

      final multipartFile = http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: imageFile.name.isNotEmpty ? imageFile.name : 'upload.jpg'
      );

      request.files.add(multipartFile);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if(response.statusCode == 200 || response.statusCode == 201 ){
        final Map<String , dynamic> responseData = jsonDecode(response.body);
        return responseData['secure_url'] as String?;
      }else{
        print('Cloudinary upload failed with status ${response.statusCode}: ${response.body}');
        return null;
      }
    }catch(e){
      print('Error uploading image to cloudinary $e' );
      return null;
    }
  }

  /// Upload a File directly (convenience method for mobile/desktop)
  static Future<String?> uploadFile(File file) async {
    return uploadImage(XFile(file.path));
  }

}