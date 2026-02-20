import 'package:json_annotation/json_annotation.dart';

part 'photo_model.g.dart';

@JsonSerializable()
class Photo {
  final int id;
  @JsonKey(fromJson: _filePathFromJson, name: 'file')
  final String imagePath;
  @JsonKey(name: 'new')
  final bool isNew;
  final bool popular;
  final String? name;
  final String? description;

  Photo({
    required this.id,
    required this.imagePath,
    required this.isNew,
    required this.popular,
    this.name,
    this.description,
  });

  static String _filePathFromJson(
    Map<String, dynamic> file,
  ) {
    return file['path'] as String;
  }

  factory Photo.fromJson(Map<String, dynamic> json) =>
      _$PhotoFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoToJson(this);
}
