import 'package:fpdart/fpdart.dart';
import 'package:timexblog/core/error/failures.dart';
import 'package:timexblog/core/usecase/usecase.dart';
import 'package:timexblog/features/blog/domain/entities/blog.dart';
import 'package:timexblog/features/blog/domain/repositories/blog_repositories.dart';

class GetAllBlogs implements UseCase<List<Blog>, NoParams> {
  final BlogRepositories blogRepositories;

  GetAllBlogs(this.blogRepositories);
  @override
  Future<Either<Failure, List<Blog>>> call(NoParams params) async {
    return await blogRepositories.getAllBlogs();
  }
}
