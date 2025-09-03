import 'package:json_annotation/json_annotation.dart';

part 'launch.g.dart';

@JsonSerializable()
class Launch {
  @JsonKey(name: "mission_name")
  final String missionName;

  @JsonKey(name: "launch_date_utc")
  final String launchDateUtc;

  @JsonKey(name: "rocket")
  final RocketName rocket;

  @JsonKey(name: "launch_site")
  final LaunchSite launchSite;

  Launch({
    required this.missionName,
    required this.launchDateUtc,
    required this.rocket,
    required this.launchSite,
  });

  factory Launch.fromJson(Map<String, dynamic> json) => _$LaunchFromJson(json);

  Map<String, dynamic> toJson() => _$LaunchToJson(this);
}

@JsonSerializable()
class RocketName {
  @JsonKey(name: "rocket_name")
  final String rocketName;

  RocketName({required this.rocketName});

  factory RocketName.fromJson(Map<String, dynamic> json) =>
      _$RocketNameFromJson(json);

  Map<String, dynamic> toJson() => _$RocketNameToJson(this);
}

@JsonSerializable()
class LaunchSite {
  @JsonKey(name: "site_name_long")
  final String siteNameLong;

  LaunchSite({required this.siteNameLong});

  factory LaunchSite.fromJson(Map<String, dynamic> json) =>
      _$LaunchSiteFromJson(json);

  Map<String, dynamic> toJson() => _$LaunchSiteToJson(this);
}
