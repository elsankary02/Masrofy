import 'package:flutter_test/flutter_test.dart';
import 'package:masrofy/core/services/shared_preferences.dart';
import 'package:masrofy/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:masrofy/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:masrofy/features/auth/domain/repositories/auth_repository.dart';
import 'package:masrofy/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:masrofy/features/auth/presentation/cubit/auth_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingAuthRepository implements AuthRepository {
  @override
  bool isLoggedIn() => false;

  @override
  getSavedUser() => null;

  @override
  Future<Never> loginLocal({
    String name = 'Masrofy User',
    String email = '',
    String photoPath = '',
  }) async {
    throw Exception('Storage write failed');
  }

  @override
  Future<void> logout() async {
    throw Exception('Logout failed');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AuthCubit authCubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SPService.init();
    authCubit = AuthCubit(AuthRepositoryImpl(AuthLocalDataSourceImpl()));
  });

  tearDown(() async {
    await authCubit.close();
  });

  test('checkSession emits unauthenticated when no session is saved', () {
    authCubit.checkSession();

    expect(authCubit.state.status, AuthStatus.unauthenticated);
    expect(authCubit.state.user, isNull);
  });

  test('loginLocal persists session across new AuthCubit instances', () async {
    await authCubit.loginLocal();

    expect(authCubit.state.status, AuthStatus.authenticated);
    expect(authCubit.state.user?.id, 'local_user');

    final reloadedCubit = AuthCubit(
      AuthRepositoryImpl(AuthLocalDataSourceImpl()),
    )..checkSession();
    addTearDown(reloadedCubit.close);

    expect(reloadedCubit.state.status, AuthStatus.authenticated);
    expect(reloadedCubit.state.user?.id, 'local_user');
  });

  test('logout clears auth session while preserving financial data', () async {
    await SPService.setString('masrofy_expenses_list', '[{"id":"1"}]');
    await authCubit.loginLocal();

    await authCubit.logout();

    expect(authCubit.state.status, AuthStatus.unauthenticated);
    expect(authCubit.state.user, isNull);
    expect(SPService.getBool('masrofy_is_logged_in'), isFalse);
    expect(SPService.getString('masrofy_local_user'), isNull);
    expect(SPService.getString('masrofy_expenses_list'), '[{"id":"1"}]');
  });

  test('corrupted user JSON falls back cleanly to unauthenticated', () async {
    await SPService.setBool('masrofy_is_logged_in', true);
    await SPService.setString('masrofy_local_user', '{invalid-json');

    authCubit.checkSession();

    expect(authCubit.state.status, AuthStatus.unauthenticated);
    expect(authCubit.state.user, isNull);
  });

  test('loginLocal and logout emit error when repository throws', () async {
    final failingCubit = AuthCubit(_FailingAuthRepository());
    addTearDown(failingCubit.close);

    await failingCubit.loginLocal();
    expect(failingCubit.state.status, AuthStatus.error);
    expect(failingCubit.state.errorMessage, contains('Storage write failed'));

    await failingCubit.logout();
    expect(failingCubit.state.status, AuthStatus.error);
    expect(failingCubit.state.errorMessage, contains('Logout failed'));
  });
}
