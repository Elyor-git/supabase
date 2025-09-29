part of 'add_job_bloc.dart';

@freezed
abstract class AddJobState with _$AddJobState {
  const factory AddJobState.initial({
    @Default(false) bool loading,
    @Default(false) bool success,
    @Default(null) String? errorMessage,
    @Default(
      CreateJobModel(
        userId: '',
        title: '',
        location: '',
        description: '',
        employmentType: EmploymentType.full_time,
        salaryMin: 0,
        salaryMax: 0,
        currency: SalaryRangeCurrency.sum,
        postedByUser: '',
        postedByDisplayName: '',
      ),
    )
    CreateJobModel jobModel,
  }) = _Initial;
}
