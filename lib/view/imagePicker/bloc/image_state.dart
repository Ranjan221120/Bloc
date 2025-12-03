import 'package:image_picker/image_picker.dart';

class ImagePickerState {
  final XFile? cameraFile,galleryFile;

  ImagePickerState({this.cameraFile,this.galleryFile});

  ImagePickerState copyWith({XFile? cameraFile,XFile? galleryFile}) =>
      ImagePickerState(cameraFile: cameraFile??this.cameraFile,galleryFile:galleryFile??this.galleryFile);
}
