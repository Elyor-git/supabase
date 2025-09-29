import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/feature/add_job/presentation/add_job_view.dart';
import 'package:supabase_test_app/feature/add_job/presentation/bloc/add_job_bloc.dart';


class AddJobPage extends StatelessWidget {
  const AddJobPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddJobBloc>()..add(AddJobEvent.init()),
      child: AddJobView(),
    );
  }
}
