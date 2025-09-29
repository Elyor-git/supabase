// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_job_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateJobModel _$CreateJobModelFromJson(Map<String, dynamic> json) =>
    _CreateJobModel(
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      employmentType: $enumDecode(
        _$EmploymentTypeEnumMap,
        json['employment_type'],
      ),
      salaryMin: (json['salary_min'] as num).toInt(),
      salaryMax: (json['salary_max'] as num).toInt(),
      currency: $enumDecode(_$SalaryRangeCurrencyEnumMap, json['currency']),
      postedByUser: json['posted_by_user'] as String,
      userId: json['user_id'] as String,
      postedByDisplayName: json['posted_by_display_name'] as String,
    );

Map<String, dynamic> _$CreateJobModelToJson(_CreateJobModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'employment_type': _$EmploymentTypeEnumMap[instance.employmentType]!,
      'salary_min': instance.salaryMin,
      'salary_max': instance.salaryMax,
      'currency': _$SalaryRangeCurrencyEnumMap[instance.currency]!,
      'posted_by_user': instance.postedByUser,
      'user_id': instance.userId,
      'posted_by_display_name': instance.postedByDisplayName,
    };

const _$EmploymentTypeEnumMap = {
  EmploymentType.full_time: 'full_time',
  EmploymentType.part_time: 'part_time',
};

const _$SalaryRangeCurrencyEnumMap = {
  SalaryRangeCurrency.sum: 'sum',
  SalaryRangeCurrency.usd: 'usd',
};
