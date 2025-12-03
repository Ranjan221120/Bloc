import 'package:image_picker/image_picker.dart';

class ImagePickerUtils {
  final imagePicker = ImagePicker();

  Future<XFile?> cameraCaptureImage()async{
    final pickedFile = await imagePicker.pickImage(source: ImageSource.camera);
    return pickedFile;
  }

  Future<XFile?> galleryImage()async{
    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    return pickedFile;
  }

}
