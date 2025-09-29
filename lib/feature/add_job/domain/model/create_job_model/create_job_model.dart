// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/enums/create_job_enums.dart';

part 'create_job_model.freezed.dart';
part 'create_job_model.g.dart';

@freezed
abstract class CreateJobModel with _$CreateJobModel {
  const factory CreateJobModel({
    required String title,
    required String description,
    required String location,
    @JsonKey(name: 'employment_type') required EmploymentType employmentType,
    @JsonKey(name: 'salary_min') required int salaryMin,
    @JsonKey(name: 'salary_max') required int salaryMax,
    required SalaryRangeCurrency currency,
    @JsonKey(name: 'posted_by_user') required String postedByUser,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'posted_by_display_name')
    required String postedByDisplayName,
  }) = _CreateJobModel;

  factory CreateJobModel.fromJson(Map<String, dynamic> json) =>
      _$CreateJobModelFromJson(json);
}
