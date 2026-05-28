// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:h01_ios/features/auth/data/repositories/auth_repository_impl.dart'
    as _i196;
import 'package:h01_ios/features/auth/domain/repositories/auth_repository.dart'
    as _i842;
import 'package:h01_ios/features/auth/presentation/manager/auth_controller.dart'
    as _i298;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i842.AuthRepository>(() => _i196.AuthRepositoryImpl());
    gh.factory<_i298.AuthController>(
        () => _i298.AuthController(gh<_i842.AuthRepository>()));
    return this;
  }
}
