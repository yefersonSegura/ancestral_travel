part of 'blog_bloc.dart';

sealed class BlogState extends Equatable {
  const BlogState();
  
  @override
  List<Object> get props => [];
}

final class BlogInitial extends BlogState {}

final class GetBlogState extends BlogInitial {
  final BlogEntitie model;
  GetBlogState(this.model);

  @override
  List<Object> get props => [model];
}

final class FailureBlogState extends BlogInitial {
  final String message;
  FailureBlogState(this.message);

  @override
  List<Object> get props => [message];
}

final class LoadingBlogState extends BlogInitial {}