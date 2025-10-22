import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tavel_agency_landing/core/constants/enum_status_page.dart';
import 'package:tavel_agency_landing/core/constants/message.dart';
import 'package:tavel_agency_landing/core/error/failure.dart';
import 'package:tavel_agency_landing/core/service/http.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/detail_blog.dart';
import 'package:tavel_agency_landing/feature/blog/domain/interfaces/i_blog.dart';

@LazySingleton(as: IBlogRepository)
class BlogRepository extends HttpService implements IBlogRepository {
  @override
  Future<Either<Failure, BlogEntitie>> getBlog(QueryBlog blog) async {
    try {
      final response = await addPath(
        "Blog?pague=${blog.page}&pagueSize=${blog.pagueSize}",
      ).get(authorization: EnumAuthenticationRequestType.none);
      if (!response.isSuccessful!) {
        return left(ServerFailure(response.message!));
      }
      final map = json.decode(response.body) as Map<String, dynamic>;
      final listModel = BlogEntitie.fromJson(map);
      return right(listModel);
    } catch (e) {
      log(e.toString());
      return const Left(ServerFailure(MessageConstants.failureErr));
    }
  }

  @override
  Future<Either<Failure, DetailBlog>> getDetailBlog(String slug) async {
    try {
      final response = await addPath(
        "Blog/$slug",
      ).get(authorization: EnumAuthenticationRequestType.none);
      if (!response.isSuccessful!) {
        return left(ServerFailure(response.message!));
      }
      final map = json.decode(response.body) as Map<String, dynamic>;
      final model = DetailBlog.fromJson(map);
      return right(model);
    } catch (e) {
      log(e.toString());
      return const Left(ServerFailure(MessageConstants.failureErr));
    }
  }
}
