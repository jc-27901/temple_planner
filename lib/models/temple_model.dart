import 'package:json_annotation/json_annotation.dart';

part 'temple_model.g.dart';

@JsonSerializable()
class Temple {
  final String id;
  final String name;
  final String location;
  final String description;
  final List<String> images;
  final String openTime;
  final List<String> bestDays;
  final CrowdPattern crowdPattern;
  final List<String> darshanTypes;
  final TempleRules rules;
  final SeniorSupport seniorSupport;
  final List<String> festivalNotes;
  final String lastUpdated;

  Temple({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.images,
    required this.openTime,
    required this.bestDays,
    required this.crowdPattern,
    required this.darshanTypes,
    required this.rules,
    required this.seniorSupport,
    required this.festivalNotes,
    required this.lastUpdated,
  });

  factory Temple.fromJson(Map<String, dynamic> json) => _$TempleFromJson(json);
  Map<String, dynamic> toJson() => _$TempleToJson(this);
}

@JsonSerializable()
class CrowdPattern {
  final String morning;
  final String afternoon;
  final String evening;

  CrowdPattern({
    required this.morning,
    required this.afternoon,
    required this.evening,
  });

  factory CrowdPattern.fromJson(Map<String, dynamic> json) => _$CrowdPatternFromJson(json);
  Map<String, dynamic> toJson() => _$CrowdPatternToJson(this);
}

@JsonSerializable()
class TempleRules {
  final bool mobileAllowed;
  final bool cameraAllowed;
  final String dressCode;

  TempleRules({
    required this.mobileAllowed,
    required this.cameraAllowed,
    required this.dressCode,
  });

  factory TempleRules.fromJson(Map<String, dynamic> json) => _$TempleRulesFromJson(json);
  Map<String, dynamic> toJson() => _$TempleRulesToJson(this);
}

@JsonSerializable()
class SeniorSupport {
  final bool wheelchair;
  final bool priorityDarshan;

  SeniorSupport({
    required this.wheelchair,
    required this.priorityDarshan,
  });

  factory SeniorSupport.fromJson(Map<String, dynamic> json) => _$SeniorSupportFromJson(json);
  Map<String, dynamic> toJson() => _$SeniorSupportToJson(this);
}
