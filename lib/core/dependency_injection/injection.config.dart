// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/auth_data_source/auth_remote_data_source.dart'
    as _i40;
import '../../features/auth/data/auth_data_source/auth_remote_data_source_imp.dart'
    as _i1071;
import '../../features/auth/data/auth_repo_imp/auth_repo_imp.dart' as _i1047;
import '../../features/auth/domain/auth_repo/auth_repo.dart' as _i649;
import '../../features/auth/domain/auth_usecases/delete_user_usecase.dart'
    as _i996;
import '../../features/auth/domain/auth_usecases/login_usecase.dart' as _i741;
import '../../features/auth/domain/auth_usecases/register_usecase.dart'
    as _i381;
import '../../features/auth/domain/auth_usecases/send_password_reset_email_usecase.dart'
    as _i71;
import '../../features/auth/domain/auth_usecases/sign_out_usecase.dart' as _i7;
import '../../features/auth/presentation/auth_bloc/auth_bloc.dart' as _i701;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i40.RemoteAuthDataSource>(
      () => _i1071.RemoteAuthDataSourceImpl(),
    );
    gh.lazySingleton<_i649.AuthRepo>(
      () => _i1047.AuthRepoImp(
        remoteAuthDataSource: gh<_i40.RemoteAuthDataSource>(),
      ),
    );
    gh.factory<_i996.DeleteAccountUsecase>(
      () => _i996.DeleteAccountUsecase(authRepo: gh<_i649.AuthRepo>()),
    );
    gh.factory<_i741.LoginUsecase>(
      () => _i741.LoginUsecase(authRepo: gh<_i649.AuthRepo>()),
    );
    gh.factory<_i381.RegisterUsecase>(
      () => _i381.RegisterUsecase(authRepo: gh<_i649.AuthRepo>()),
    );
    gh.factory<_i71.SendPasswordResetEmailUsecase>(
      () => _i71.SendPasswordResetEmailUsecase(authRepo: gh<_i649.AuthRepo>()),
    );
    gh.factory<_i7.SignOutUsecase>(
      () => _i7.SignOutUsecase(authRepo: gh<_i649.AuthRepo>()),
    );
    gh.factory<_i701.AuthBloc>(
      () => _i701.AuthBloc(
        loginUsecase: gh<_i741.LoginUsecase>(),
        registerUsecase: gh<_i381.RegisterUsecase>(),
        signOutUsecase: gh<_i7.SignOutUsecase>(),
        sendPasswordResetEmailUsecase: gh<_i71.SendPasswordResetEmailUsecase>(),
      ),
    );
    return this;
  }
}
