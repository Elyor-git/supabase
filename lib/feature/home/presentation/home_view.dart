import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/core/extensions/font_extension.dart';
import 'package:supabase_test_app/core/extensions/text_extension.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';
import 'package:supabase_test_app/core/widgets/button.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/job/job.dart';
import 'package:supabase_test_app/feature/home/domain/repository/home_repository.dart';
import 'package:supabase_test_app/feature/home/presentation/bloc/home_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = getIt<HomeRepository>();
    return BlocListener<HomeBloc, HomeState>(
      listener: (_, state) {
        if (state.success) {
          context.go('/login');
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.secondary,
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Button(
              onPressed: () => context.push('/add_job'),
              text: 'Create Job Post',
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: context.colors.secondary,
          centerTitle: true,
          title: 'Your jobs list'.s(16).w(TypeWeight.semiBold),
          actions: [
            IconButton(
              onPressed: () => context.read<HomeBloc>().add(HomeEvent.logOut()),
              icon: Icon(Icons.logout),
            ),
          ],
        ),

        body: StreamBuilder<List<Job>>(
          stream: repository.loadJobs(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            final jobs = snapshot.data ?? [];

            if (jobs.isEmpty) {
              return const Center(child: Text("No jobs found"));
            }

            return SingleChildScrollView(
              child: Column(
                children: jobs.map((job) => _jobCard(context, job)).toList(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _jobCard(BuildContext context, Job job) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 8),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              job.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              job.postedByDisplayName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.blue),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    job.postedByDisplayName,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(job.employmentType),
                  backgroundColor: Colors.blue.shade50,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              "${job.salaryMin} - ${job.salaryMax} ${job.currency}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: job.status == "open"
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  job.status.toUpperCase(),
                  style: TextStyle(
                    color: job.status == "open"
                        ? Colors.green.shade800
                        : Colors.red.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
