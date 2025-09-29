import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/db/user_box.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/job/job.dart';
import 'package:supabase_test_app/feature/home/domain/repository/home_repository.dart';


@Injectable(as: HomeRepository)
class HomeRepositoryImpl extends HomeRepository {
  @override
  Stream<List<Job>> loadJobs() {
    final user = UserBox.get();

    return Supabase.instance.client
        .from('jobs')
        .stream(primaryKey: ['id'])
        .eq('posted_by_user', user!.id)
        .map((rows) => rows.map((job) => Job.fromJson(job)).toList());
  }
}
