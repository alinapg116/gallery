// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Photo _$PhotoFromJson(Map<String, dynamic> json) => Photo(
  id: (json['id'] as num).toInt(),
  imagePath: Photo._filePathFromJson(json['file'] as Map<String, dynamic>),
  isNew: json['new'] as bool,
  popular: json['popular'] as bool,
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$PhotoToJson(Photo instance) => <String, dynamic>{
  'id': instance.id,
  'file': instance.imagePath,
  'new': instance.isNew,
  'popular': instance.popular,
  'name': instance.name,
  'description': instance.description,
};
