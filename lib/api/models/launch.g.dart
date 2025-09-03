// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'launch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Launch _$LaunchFromJson(Map<String, dynamic> json) => Launch(
      missionName: json['mission_name'] as String,
      launchDateUtc: json['launch_date_utc'] as String,
      rocket: RocketName.fromJson(json['rocket'] as Map<String, dynamic>),
      launchSite:
          LaunchSite.fromJson(json['launch_site'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LaunchToJson(Launch instance) => <String, dynamic>{
      'mission_name': instance.missionName,
      'launch_date_utc': instance.launchDateUtc,
      'rocket': instance.rocket,
      'launch_site': instance.launchSite,
    };

RocketName _$RocketNameFromJson(Map<String, dynamic> json) => RocketName(
      rocketName: json['rocket_name'] as String,
    );

Map<String, dynamic> _$RocketNameToJson(RocketName instance) =>
    <String, dynamic>{
      'rocket_name': instance.rocketName,
    };

LaunchSite _$LaunchSiteFromJson(Map<String, dynamic> json) => LaunchSite(
      siteNameLong: json['site_name_long'] as String,
    );

Map<String, dynamic> _$LaunchSiteToJson(LaunchSite instance) =>
    <String, dynamic>{
      'site_name_long': instance.siteNameLong,
    };
