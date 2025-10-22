import 'package:dartz/dartz.dart';
import 'package:tavel_agency_landing/core/error/failure.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/detail_blog.dart';

abstract class IBlogRepository {
  Future<Either<Failure, BlogEntitie>> getBlog(QueryBlog blog);
  Future<Either<Failure, DetailBlog>> getDetailBlog(String slug);
}