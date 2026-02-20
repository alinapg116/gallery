import 'package:dio/dio.dart';
import 'package:gallery/core/auth/auth_service.dart';
import 'package:gallery/core/network/dio_client.dart';
import 'package:gallery/features/gallery/data/model/photo_model.dart';

class PhotoRepository {
  final AuthService authService;

  PhotoRepository(this.authService);

  Future<List<Photo>> getPhotos({
    required int page,
    required int itemsPerPage,
    bool? isPopular,
  }) async {
    try {
      final token = authService.token;

      final response = await dio.get(
        'photos',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
        queryParameters: {
          'page': page,
          'itemsPerPage': itemsPerPage,
        },
      );

      final List<dynamic> photosJson =
          response.data['hydra:member'];

      final photos = photosJson
          .map((json) => Photo.fromJson(json))
          .toList();

      if (isPopular == true) {
        return photos.where((p) => p.popular).toList();
      }

      return photos;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type ==
              DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception("No internet connection");
      }

      final statusCode = e.response?.statusCode;

      if (statusCode == 401) {
        throw Exception("Unauthorized");
      }

      if (statusCode == 500) {
        throw Exception("Server error");
      }

      throw Exception("Something went wrong");
    }
  }

  Future<Photo> getPhotoById(int id) async {
    final token = authService.token;

    final response = await dio.get(
      'photos/$id',
      options: Options(
        headers: {'Authorization': 'Bearer $token'},
      ),
    );

    return Photo.fromJson(response.data);
  }
}
