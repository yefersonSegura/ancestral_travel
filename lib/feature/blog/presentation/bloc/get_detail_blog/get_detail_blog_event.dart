part of 'get_detail_blog_bloc.dart';

sealed class GetDetailBlogEvent extends Equatable {
  const GetDetailBlogEvent();

  @override
  List<Object> get props => [];
}

class GetBlogDetailEvent extends GetDetailBlogEvent {
  final String slug;
  const GetBlogDetailEvent(this.slug);
}
