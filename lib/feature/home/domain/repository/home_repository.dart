import 'package:supabase_test_app/feature/add_job/domain/model/job/job.dart';

abstract class HomeRepository {
  Stream<List<Job>> loadJobs();
}
