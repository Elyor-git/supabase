part of 'add_job_bloc.dart';

@freezed
abstract class AddJobEvent with _$AddJobEvent {
  const factory AddJobEvent.init() = _Init;

  const factory AddJobEvent.createJob() = _CreateJob;

  const factory AddJobEvent.clearError() = _ClearError;

  const factory AddJobEvent.updateJobModel(CreateJobModel updated) =
      _UpdateJobModel;
}
