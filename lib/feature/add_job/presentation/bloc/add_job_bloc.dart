import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_test_app/core/db/user_box.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/create_job_model/create_job_model.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/enums/create_job_enums.dart';
import 'package:supabase_test_app/feature/add_job/domain/repository/add_job_repository.dart';

part 'add_job_bloc.freezed.dart';
part 'add_job_event.dart';
part 'add_job_state.dart';

@injectable
class AddJobBloc extends Bloc<AddJobEvent, AddJobState> {
  final AddJobRepository _repository;

  AddJobBloc(this._repository) : super(const AddJobState.initial()) {
    on<AddJobEvent>((events, emit) async {
      await events.map(
        init: (_) => _init(emit),
        updateJobModel: (event) => _updateJobModel(event, emit),
        createJob: (_) => _createJob(emit),
        clearError: (_) => _clearError(emit),
      );
    });
  }

  _clearError(Emitter<AddJobState> emit) async {
    emit(state.copyWith(errorMessage: null));
  }

  _createJob(Emitter<AddJobState> emit) async {
    final request = await _repository.createJob(state.jobModel);
    request.when(
      (success) {
        emit(state.copyWith(success: true, errorMessage: 'Job created'));
      },
      (failure) {
        print(failure.message);
        emit(state.copyWith(errorMessage: failure.message));
      },
    );
  }

  _init(Emitter<AddJobState> emit) {
    final userBox = UserBox.get();
    final userId = userBox?.id;
    if (userId == null) return;
    final defaultJobModel = CreateJobModel(
      userId: userId,
      title: '',
      location: '',
      description: '',
      employmentType: EmploymentType.full_time,
      salaryMin: 0,
      salaryMax: 0,
      currency: SalaryRangeCurrency.sum,
      postedByUser: userId,
      postedByDisplayName: '',
    );

    emit(state.copyWith(jobModel: defaultJobModel));
  }

  _updateJobModel(_UpdateJobModel event, Emitter<AddJobState> emit) {
    emit(state.copyWith(jobModel: event.updated));
  }
}
