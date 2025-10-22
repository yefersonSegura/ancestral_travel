part of 'get_detail_blog_bloc.dart';

sealed class GetDetailBlogState extends Equatable {
  const GetDetailBlogState();

  @override
  List<Object> get props => [];
}

final class GetDetailBlogInitial extends GetDetailBlogState {}

final class GetDetailsBlogState extends GetDetailBlogState {
  final DetailBlog model;
  const GetDetailsBlogState(this.model);

  @override
  List<Object> get props => [model];
}

final class FailureGetDetailBlogState extends GetDetailBlogInitial {
  final String message;
  FailureGetDetailBlogState(this.message);

  @override
  List<Object> get props => [message];
}

final class LoadingGetDetailBlogState extends GetDetailBlogInitial {}
