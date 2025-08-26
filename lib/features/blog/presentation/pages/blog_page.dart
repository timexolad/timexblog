import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timexblog/core/common/widgets/loader.dart';
import 'package:timexblog/core/common/widgets/sign_out_page.dart';
import 'package:timexblog/core/theme/app_pallete.dart';
import 'package:timexblog/core/utils/show_snackbar.dart';
import 'package:timexblog/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:timexblog/features/blog/presentation/pages/add_new_blog_page.dart';
import 'package:timexblog/features/blog/presentation/widgets/blog_card.dart';

class BlogPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => BlogPage());
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  void initState() {
    super.initState();
    context.read<BlogBloc>().add(BlogGetAllBlogs());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return SignOut();
          },
        ),
        title: Text('TimexBlog'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, AddNewBlogPage.route());
            },
            icon: Icon(CupertinoIcons.add_circled),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            showSnackBar(context, state.error);
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return Loader();
          }
          if (state is BlogDisplaySuccess) {
            return ListView.builder(
              itemCount: state.blogs.length,
              itemBuilder: (context, index) {
                final blog = state.blogs[index];
                return BlogCard(
                  blog: blog,
                  color:
                      index % 2 == 0
                          ? AppPallete.gradient1
                          : AppPallete.gradient2,
                );
              },
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
