import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tavel_agency_landing/core/IoC/injectable.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/bloc/get_blog/blog_bloc.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/bloc/get_detail_blog/get_detail_blog_bloc.dart';

class BlocProvides {
  final providers = [
    BlocProvider<BlogBloc>(create: (_) => getIt.get<BlogBloc>()),
    BlocProvider<GetDetailBlogBloc>(create: (_)=> getIt.get<GetDetailBlogBloc>())
  ];
  }