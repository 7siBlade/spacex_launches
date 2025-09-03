// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rocket.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rocket _$RocketFromJson(Map<String, dynamic> json) => Rocket(
      rocketName: json['rocket_name'] as String,
      flickrImages: (json['flickr_images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RocketToJson(Rocket instance) => <String, dynamic>{
      'rocket_name': instance.rocketName,
      'flickr_images': instance.flickrImages,
    };
