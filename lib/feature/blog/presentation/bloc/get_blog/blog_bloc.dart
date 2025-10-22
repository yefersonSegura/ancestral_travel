
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:tavel_agency_landing/core/error/failure.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/feature/blog/domain/interfaces/i_blog.dart';

part 'blog_event.dart';
part 'blog_state.dart';

@injectable
class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final  IBlogRepository _blogRepository;
  BlogBloc(this._blogRepository) : super(BlogInitial()) {
    on<GetBlogEvent>((event, emit) async {
        emit(LoadingBlogState());
      final result = await _blogRepository.getBlog(
        event.model,
      );
      result.fold(
        (l) {
          if (l is ServerFailure) {
            emit(FailureBlogState(l.message));
          }
        },
        (r) {
          emit(GetBlogState(r));
        },
      );
    });
  }
}
