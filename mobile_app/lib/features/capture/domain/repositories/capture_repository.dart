import 'package:image_picker/image_picker.dart';

abstract class CaptureRepository {
  Future<String> uploadImageForAnalysis({
    required XFile image,
    required String category,
    required DateTime mealDate,
    required String mealTime,
    String? name,
    String? notes,
  });
}
