import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/bloc/get_blog/blog_bloc.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/widgets/item_widget.dart';

class BlogFeedSection extends StatefulWidget {
  const BlogFeedSection({super.key});

  @override
  State<BlogFeedSection> createState() => _BlogFeedSectionState();
}

class _BlogFeedSectionState extends State<BlogFeedSection> {
  late BlogBloc _blogBloc;
  late QueryBlog _queryBlog;

  @override
  void initState() {
    _queryBlog = QueryBlog(pagueSize: 4);
    _blogBloc = context.read<BlogBloc>();
    _blogBloc.add(GetBlogEvent(_queryBlog));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 900;

    return BlocBuilder<BlogBloc, BlogState>(
      builder: (context, state) {
        if (state is GetBlogState) {
          if (state.model.posts.isEmpty) {
            return Container();
          } else {
            return Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 80,
                vertical: isMobile ? 60 : 100,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 CABECERA DEL BLOG
                  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Blog de Viajes",
                            style: GoogleFonts.playfairDisplay(
                              fontSize: isMobile ? 28 : 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          if (!isMobile)
                            SizedBox(
                              width: 300,
                              height: 45,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Buscar artículo...",
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    color: Colors.grey,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(40),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      )
                      .animate()
                      .fadeIn(duration: 800.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 40),

                  // 🔸 GRID DE PUBLICACIONES
                  LayoutBuilder(
                    builder: (context, constraints) {
                      int crossAxisCount = 3;
                      if (constraints.maxWidth < 1100) crossAxisCount = 2;
                      if (constraints.maxWidth < 700) crossAxisCount = 1;

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.model.posts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 30,
                          mainAxisSpacing: 30,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          final post = state.model.posts[index];
                          return CardItemBlogWidget(index: index, item: post);
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          }
        }
        return Container();
      },
    );
  }
}
