// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'job.freezed.dart';
part 'job.g.dart';

@freezed
abstract class Job with _$Job {
  const factory Job({
    required int id,
    @JsonKey(name: 'posted_by_user') required String postedByUser,
    @JsonKey(name: 'posted_by_display_name')
    required String postedByDisplayName,
    required String title,
    required String description,
    required String location,
    @JsonKey(name: 'employment_type') required String employmentType,
    @JsonKey(name: 'salary_min') required int salaryMin,
    @JsonKey(name: 'salary_max') required int salaryMax,
    required String currency,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    String? searchTsv,
    @JsonKey(name: 'user_id') required String userId,
  }) = _Job;

  factory Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);
}
