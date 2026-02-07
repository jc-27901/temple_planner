// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temple_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Temple _$TempleFromJson(Map<String, dynamic> json) => Temple(
  id: json['id'] as String,
  name: json['name'] as String,
  location: json['location'] as String,
  description: json['description'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
  openTime: json['openTime'] as String,
  bestDays: (json['bestDays'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  crowdPattern: CrowdPattern.fromJson(
    json['crowdPattern'] as Map<String, dynamic>,
  ),
  darshanTypes: (json['darshanTypes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  rules: TempleRules.fromJson(json['rules'] as Map<String, dynamic>),
  seniorSupport: SeniorSupport.fromJson(
    json['seniorSupport'] as Map<String, dynamic>,
  ),
  festivalNotes: (json['festivalNotes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  lastUpdated: json['lastUpdated'] as String,
);

Map<String, dynamic> _$TempleToJson(Temple instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'location': instance.location,
  'description': instance.description,
  'images': instance.images,
  'openTime': instance.openTime,
  'bestDays': instance.bestDays,
  'crowdPattern': instance.crowdPattern,
  'darshanTypes': instance.darshanTypes,
  'rules': instance.rules,
  'seniorSupport': instance.seniorSupport,
  'festivalNotes': instance.festivalNotes,
  'lastUpdated': instance.lastUpdated,
};

CrowdPattern _$CrowdPatternFromJson(Map<String, dynamic> json) => CrowdPattern(
  morning: json['morning'] as String,
  afternoon: json['afternoon'] as String,
  evening: json['evening'] as String,
);

Map<String, dynamic> _$CrowdPatternToJson(CrowdPattern instance) =>
    <String, dynamic>{
      'morning': instance.morning,
      'afternoon': instance.afternoon,
      'evening': instance.evening,
    };

TempleRules _$TempleRulesFromJson(Map<String, dynamic> json) => TempleRules(
  mobileAllowed: json['mobileAllowed'] as bool,
  cameraAllowed: json['cameraAllowed'] as bool,
  dressCode: json['dressCode'] as String,
);

Map<String, dynamic> _$TempleRulesToJson(TempleRules instance) =>
    <String, dynamic>{
      'mobileAllowed': instance.mobileAllowed,
      'cameraAllowed': instance.cameraAllowed,
      'dressCode': instance.dressCode,
    };

SeniorSupport _$SeniorSupportFromJson(Map<String, dynamic> json) =>
    SeniorSupport(
      wheelchair: json['wheelchair'] as bool,
      priorityDarshan: json['priorityDarshan'] as bool,
    );

Map<String, dynamic> _$SeniorSupportToJson(SeniorSupport instance) =>
    <String, dynamic>{
      'wheelchair': instance.wheelchair,
      'priorityDarshan': instance.priorityDarshan,
    };
