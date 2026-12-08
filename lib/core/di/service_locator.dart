import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';

class AppDependencies {
  AppDependencies._();

  static AuthCubit createAuthCubit() {
    final dataSource = AuthLocalDataSourceImpl();
    final repository = AuthRepositoryImpl(dataSource);
    return AuthCubit(repository)..checkSession();
  }
}
