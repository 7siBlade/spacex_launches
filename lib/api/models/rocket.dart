import 'package:json_annotation/json_annotation.dart';

part 'rocket.g.dart';

@JsonSerializable()
class Rocket {
  @JsonKey(name: 'rocket_name')
  final String rocketName;

  @JsonKey(name: 'flickr_images')
  final List<String> flickrImages;

  Rocket({required this.rocketName, required this.flickrImages});

  factory Rocket.fromJson(Map<String, dynamic> json) => _$RocketFromJson(json);
  Map<String, dynamic> toJson() => _$RocketToJson(this);
}
