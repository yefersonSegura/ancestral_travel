// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../feature/blog/domain/interfaces/i_blog.dart' as _i973;
import '../../feature/blog/domain/repository/blog_repository.dart' as _i931;
import '../../feature/blog/presentation/bloc/get_blog/blog_bloc.dart' as _i381;
import '../../feature/blog/presentation/bloc/get_detail_blog/get_detail_blog_bloc.dart'
    as _i721;
import 'external_module.dart' as _i489;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final externalModule = _$ExternalModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => externalModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i973.IBlogRepository>(() => _i931.BlogRepository());
    gh.factory<_i381.BlogBloc>(
        () => _i381.BlogBloc(gh<_i973.IBlogRepository>()));
    gh.factory<_i721.GetDetailBlogBloc>(
        () => _i721.GetDetailBlogBloc(gh<_i973.IBlogRepository>()));
    return this;
  }
}

class _$ExternalModule extends _i489.ExternalModule {}
