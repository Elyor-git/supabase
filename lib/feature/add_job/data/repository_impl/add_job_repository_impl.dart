import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/network/error/handler.dart';
import 'package:supabase_test_app/core/network/response/either_response.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/create_job_model/create_job_model.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/job/job.dart';
import 'package:supabase_test_app/feature/add_job/domain/repository/add_job_repository.dart';


@Injectable(as: AddJobRepository)
class AddJobRepositoryImpl extends AddJobRepository {
  @override
  ResultResponse<Job> createJob(CreateJobModel createJob) async {
    try {
      final value = await Supabase.instance.client
          .from('jobs')
          .insert(createJob.toJson())
          .select()
          .single();

      final result = Job.fromJson(value);
      return Success(result);
    } catch (error) {
      return Error(ErrorHandler.handle(error));
    }
  }
}
