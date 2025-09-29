import 'package:go_router/go_router.dart';
import 'package:supabase_test_app/core/db/user_box.dart';
import 'package:supabase_test_app/feature/add_job/presentation/add_job_page.dart';
import 'package:supabase_test_app/feature/home/presentation/home_page.dart';
import 'package:supabase_test_app/feature/login/presentation/login_page.dart';
import 'package:supabase_test_app/feature/sign_up/presentation/sign_up_page.dart';


class GoRouterConfig {
  GoRouter get goRouterConfig => GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => HomePage(),
        redirect: (context, state) {
          final user = UserBox.get();
          return user == null ? '/login' : '/';
        },
      ),
      GoRoute(path: '/login', builder: (context, state) => LoginPage()),
      GoRoute(path: '/sign_up', builder: (context, state) => SignUpPage()),
      GoRoute(path: '/add_job', builder: (context, state) => AddJobPage()),
    ],
  );
}
