abstract class ImagePickerEvent{
  ImagePickerEvent();
}


class CameraImage extends ImagePickerEvent {}

class GalleryImage extends ImagePickerEvent {}