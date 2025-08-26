import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:timexblog/core/error/failures.dart';
import 'package:timexblog/features/blog/domain/entities/blog.dart';

abstract interface class BlogRepositories {
  Future<Either<Failure, Blog>> uploadBlog({
    required File image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  });
  Future<Either<Failure, List<Blog>>> getAllBlogs();
}
