// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Job _$JobFromJson(Map<String, dynamic> json) => _Job(
  id: (json['id'] as num).toInt(),
  postedByUser: json['posted_by_user'] as String,
  postedByDisplayName: json['posted_by_display_name'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  location: json['location'] as String,
  employmentType: json['employment_type'] as String,
  salaryMin: (json['salary_min'] as num).toInt(),
  salaryMax: (json['salary_max'] as num).toInt(),
  currency: json['currency'] as String,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  searchTsv: json['searchTsv'] as String?,
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$JobToJson(_Job instance) => <String, dynamic>{
  'id': instance.id,
  'posted_by_user': instance.postedByUser,
  'posted_by_display_name': instance.postedByDisplayName,
  'title': instance.title,
  'description': instance.description,
  'location': instance.location,
  'employment_type': instance.employmentType,
  'salary_min': instance.salaryMin,
  'salary_max': instance.salaryMax,
  'currency': instance.currency,
  'status': instance.status,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'searchTsv': instance.searchTsv,
  'user_id': instance.userId,
};
