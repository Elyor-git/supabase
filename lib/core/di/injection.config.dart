// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_test_app/feature/add_job/data/repository_impl/add_job_repository_impl.dart'
    as _i5;
import 'package:supabase_test_app/feature/add_job/domain/repository/add_job_repository.dart'
    as _i723;
import 'package:supabase_test_app/feature/add_job/presentation/bloc/add_job_bloc.dart'
    as _i797;
import 'package:supabase_test_app/feature/home/data/repository_impl/home_repository_impl.dart'
    as _i325;
import 'package:supabase_test_app/feature/home/domain/repository/home_repository.dart'
    as _i252;
import 'package:supabase_test_app/feature/home/presentation/bloc/home_bloc.dart'
    as _i592;
import 'package:supabase_test_app/feature/login/data/repository_impl/login_repository_impl.dart'
    as _i1049;
import 'package:supabase_test_app/feature/login/domain/repository/login_repository.dart'
    as _i715;
import 'package:supabase_test_app/feature/login/presentation/bloc/login_bloc.dart'
    as _i747;
import 'package:supabase_test_app/feature/sign_up/domain/data/sign_up_repository_impl.dart'
    as _i163;
import 'package:supabase_test_app/feature/sign_up/domain/repository/sign_up_repository.dart'
    as _i224;
import 'package:supabase_test_app/feature/sign_up/presentation/bloc/sign_up_bloc.dart'
    as _i245;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i592.HomeBloc>(() => _i592.HomeBloc());
    gh.factory<_i224.SignUpRepository>(() => _i163.SignUpRepositoryImpl());
    gh.factory<_i715.LoginRepository>(() => _i1049.LoginRepositoryImpl());
    gh.factory<_i723.AddJobRepository>(() => _i5.AddJobRepositoryImpl());
    gh.factory<_i252.HomeRepository>(() => _i325.HomeRepositoryImpl());
    gh.factory<_i797.AddJobBloc>(
      () => _i797.AddJobBloc(gh<_i723.AddJobRepository>()),
    );
    gh.factory<_i747.LoginBloc>(
      () => _i747.LoginBloc(gh<_i715.LoginRepository>()),
    );
    gh.factory<_i245.SignUpBloc>(
      () => _i245.SignUpBloc(gh<_i224.SignUpRepository>()),
    );
    return this;
  }
}
