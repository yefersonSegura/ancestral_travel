// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:flutter/material.dart' as _i5;
import 'package:tavel_agency_landing/feature/auth/presentation/views/login.dart'
    as _i3;
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart'
    as _i6;
import 'package:tavel_agency_landing/feature/blog/presentation/view/blog_detail_page.dart'
    as _i1;
import 'package:tavel_agency_landing/feature/home/page.dart' as _i2;

abstract class $AppRouter extends _i4.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i4.PageFactory> pagesMap = {
    BlogDetailRoute.name: (routeData) {
      final args = routeData.argsAs<BlogDetailRouteArgs>();
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.BlogDetailPage(
          key: args.key,
          model: args.model,
        ),
      );
    },
    HomeApp.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i2.HomeApp(),
      );
    },
    LoginRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.LoginScreen(),
      );
    },
  };
}

/// generated route for
/// [_i1.BlogDetailPage]
class BlogDetailRoute extends _i4.PageRouteInfo<BlogDetailRouteArgs> {
  BlogDetailRoute({
    _i5.Key? key,
    required _i6.Post model,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          BlogDetailRoute.name,
          args: BlogDetailRouteArgs(
            key: key,
            model: model,
          ),
          initialChildren: children,
        );

  static const String name = 'BlogDetailRoute';

  static const _i4.PageInfo<BlogDetailRouteArgs> page =
      _i4.PageInfo<BlogDetailRouteArgs>(name);
}

class BlogDetailRouteArgs {
  const BlogDetailRouteArgs({
    this.key,
    required this.model,
  });

  final _i5.Key? key;

  final _i6.Post model;

  @override
  String toString() {
    return 'BlogDetailRouteArgs{key: $key, model: $model}';
  }
}

/// generated route for
/// [_i2.HomeApp]
class HomeApp extends _i4.PageRouteInfo<void> {
  const HomeApp({List<_i4.PageRouteInfo>? children})
      : super(
          HomeApp.name,
          initialChildren: children,
        );

  static const String name = 'HomeApp';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i4.PageRouteInfo<void> {
  const LoginRoute({List<_i4.PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}
