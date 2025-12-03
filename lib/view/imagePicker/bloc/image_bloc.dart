import 'package:bloc/bloc.dart';

import '../../../config/utils/image_picker_utils.dart';
import 'image_event.dart';
import 'image_state.dart';

class ImageBloc extends Bloc<ImagePickerEvent, ImagePickerState> {

  ImagePickerUtils imagePickerUtils;

  ImageBloc(this.imagePickerUtils): super(ImagePickerState()) {
    on<CameraImage>(_cameraImage);
    on<GalleryImage>(_galleryImage);
  }

  Future<void> _cameraImage(CameraImage event, Emitter<ImagePickerState> emit) async{
    final cameraFile = await imagePickerUtils.cameraCaptureImage();
    emit(state.copyWith(cameraFile: cameraFile));
  }

  Future<void> _galleryImage(GalleryImage event, Emitter<ImagePickerState> emit)async{
    final galleryFile = await imagePickerUtils.galleryImage();
    emit(state.copyWith(galleryFile: galleryFile));
  }

}