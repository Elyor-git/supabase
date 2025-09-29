import 'package:supabase_test_app/core/network/response/either_response.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/create_job_model/create_job_model.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/job/job.dart';

abstract class AddJobRepository {
  ResultResponse<Job> createJob(CreateJobModel createJob);
}
