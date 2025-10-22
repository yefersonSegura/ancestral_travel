import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:tavel_agency_landing/core/error/failure.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/detail_blog.dart';
import 'package:tavel_agency_landing/feature/blog/domain/interfaces/i_blog.dart';

part 'get_detail_blog_event.dart';
part 'get_detail_blog_state.dart';

@injectable
class GetDetailBlogBloc extends Bloc<GetDetailBlogEvent, GetDetailBlogState> {
  final IBlogRepository _blogRepository;
  GetDetailBlogBloc(this._blogRepository) : super(GetDetailBlogInitial()) {
    on<GetBlogDetailEvent>((event, emit) async {
      emit(LoadingGetDetailBlogState());
      final result = await _blogRepository.getDetailBlog(event.slug);
      result.fold(
        (l) {
          if (l is ServerFailure) {
            emit(FailureGetDetailBlogState(l.message));
          }
        },
        (r) {
          emit(GetDetailsBlogState(r));
        },
      );
    });
  }
}
