// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../data/repositories/auth/auth_repository.dart' as _i401;
import '../data/repositories/auth/auth_repository_dev.dart' as _i860;
import '../data/repositories/auth/auth_repository_remote.dart' as _i399;
import '../data/repositories/camera/camera_repository.dart' as _i711;
import '../data/repositories/camera/camera_repository_remote.dart' as _i156;
import '../data/repositories/card_reader/id_card_service_repository.dart'
    as _i503;
import '../data/repositories/card_reader/id_card_service_repository_impl.dart'
    as _i632;
import '../data/repositories/gate_log/gate_log_repository.dart' as _i738;
import '../data/repositories/gate_log/gate_log_repository_remote.dart' as _i667;
import '../data/repositories/member/member_repository.dart' as _i379;
import '../data/repositories/member/member_repository_local.dart' as _i176;
import '../data/repositories/member/member_repository_remote.dart' as _i155;
import '../data/repositories/printer/printer_repository.dart' as _i413;
import '../data/repositories/printer/printer_repository_local.dart' as _i228;
import '../data/repositories/registered_user/registered_user_service_repository.dart'
    as _i184;
import '../data/repositories/registered_user/registered_user_service_repository_impl.dart'
    as _i709;
import '../data/repositories/report/report_repository.dart' as _i827;
import '../data/repositories/report/report_repository_remote.dart' as _i487;
import '../data/repositories/user/user_repository.dart' as _i958;
import '../data/repositories/user/user_repository_remote.dart' as _i570;
import '../data/repositories/visitor/visitor_repository.dart' as _i441;
import '../data/repositories/visitor/visitor_repository_remote.dart' as _i367;
import '../data/services/api/api_service.dart' as _i552;
import '../data/services/api/id_card_service.dart' as _i950;
import '../data/services/api/registered_user_service.dart' as _i217;
import '../data/services/local/shared_preferences_service.dart' as _i43;
import 'injector.dart' as _i811;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferencesModule = _$SharedPreferencesModule();
    final dioModule = _$DioModule();
    final apiServiceModule = _$ApiServiceModule();
    final idCardServiceModule = _$IdCardServiceModule();
    final registeredUserServiceModule = _$RegisteredUserServiceModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => sharedPreferencesModule.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i43.SharedPreferencesService>(
      () => _i43.SharedPreferencesService(),
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio);
    gh.singleton<_i401.AuthRepository>(
      () => _i860.AuthRepositoryDev(),
      registerFor: {_dev},
    );
    gh.factory<_i379.MemberRepository>(
      () => _i176.MemberRepositoryLocal(),
      registerFor: {_dev},
    );
    gh.singleton<_i552.ApiService>(
      () => apiServiceModule.create(gh<_i361.Dio>()),
    );
    gh.singleton<_i950.IdCardService>(
      () => idCardServiceModule.create(gh<_i361.Dio>()),
    );
    gh.singleton<_i217.RegisteredUserService>(
      () => registeredUserServiceModule.create(gh<_i361.Dio>()),
    );
    gh.singleton<_i413.PrinterRepository>(
      () => _i228.PrinterRepositoryLocal(
        sharedPreferencesService: gh<_i43.SharedPreferencesService>(),
      ),
    );
    gh.factory<_i379.MemberRepository>(
      () => _i155.MemberRepositoryRemote(apiService: gh<_i552.ApiService>()),
      registerFor: {_prod},
    );
    gh.factory<_i441.VisitorRepository>(
      () => _i367.VisitorRepositoryRemote(apiService: gh<_i552.ApiService>()),
    );
    gh.factory<_i958.UserRepository>(
      () => _i570.UserRepositoryRemote(apiService: gh<_i552.ApiService>()),
    );
    gh.factory<_i738.GateLogRepository>(
      () => _i667.GateLogRepositoryRemote(apiService: gh<_i552.ApiService>()),
    );
    gh.singleton<_i401.AuthRepository>(
      () => _i399.AuthRepositoryRemote(
        dio: gh<_i361.Dio>(),
        apiService: gh<_i552.ApiService>(),
        sharedPreferencesService: gh<_i43.SharedPreferencesService>(),
      ),
      registerFor: {_prod},
    );
    gh.factory<_i827.ReportRepository>(
      () => _i487.ReportRepositoryRemote(apiService: gh<_i552.ApiService>()),
    );
    gh.factory<_i711.CameraRepository>(
      () => _i156.CameraRepositoryRemote(apiService: gh<_i552.ApiService>()),
    );
    gh.factory<_i503.IdCardServiceRepository>(
      () => _i632.IdCardServiceRepositoryImpl(
        idCardService: gh<_i950.IdCardService>(),
        dio: gh<_i361.Dio>(),
      ),
    );
    gh.factory<_i184.RegisteredUserServiceRepository>(
      () => _i709.RegisteredUserServiceRepositoryImpl(
        registeredUserService: gh<_i217.RegisteredUserService>(),
      ),
    );
    return this;
  }
}

class _$SharedPreferencesModule extends _i811.SharedPreferencesModule {}

class _$DioModule extends _i811.DioModule {}

class _$ApiServiceModule extends _i552.ApiServiceModule {}

class _$IdCardServiceModule extends _i950.IdCardServiceModule {}

class _$RegisteredUserServiceModule extends _i217.RegisteredUserServiceModule {}
