import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/bloc/get_detail_blog/get_detail_blog_bloc.dart';
import 'package:tavel_agency_landing/shared/blog_content_html.dart';

@RoutePage()
class BlogDetailPage extends StatefulWidget {
  final Post model;
  const BlogDetailPage({super.key, required this.model});

  @override
  State<BlogDetailPage> createState() => _BlogDetailPageState();
}

class _BlogDetailPageState extends State<BlogDetailPage> {
  late GetDetailBlogBloc _detailBlogBloc;
  @override
  void initState() {
    _detailBlogBloc = context.read<GetDetailBlogBloc>();
    _detailBlogBloc.add(GetBlogDetailEvent(widget.model.slug));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<GetDetailBlogBloc, GetDetailBlogState>(
        builder: (context, state) {
          if (state is GetDetailsBlogState) {
            if (state.model.postId == 0) {
              return Container();
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    // 🌄 Hero con gradiente y sombra
                    Stack(
                      children: [
                        Image.network(
                          state.model.featuredImageUrl,
                          height: size.height * 0.55,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              height: size.height * 0.55,
                              width: double.infinity,
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.orange,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: size.height * 0.66,
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/c2.jpg',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                color: Colors.black26,
                                child: const Icon(
                                  Icons.broken_image_outlined,
                                  color: Colors.white70,
                                  size: 50,
                                ),
                              ),
                            );
                          },
                        ).animate().fadeIn(duration: 1200.ms),
                        Container(
                          height: size.height * 0.66,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black54,
                                Colors.transparent,
                                Colors.transparent,
                                Colors.white,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0, 0.4, 0.8, 1],
                            ),
                          ),
                        ),
                        // 📌 Título, autor, fecha, categoría
                        Positioned(
                          bottom: 40,
                          left: 25,
                          right: 25,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  "Guía • Ecuador",
                                  style: GoogleFonts.lato(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ).animate().fadeIn(
                                duration: 700.ms,
                                delay: 200.ms,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                    state.model.title,
                                    style: GoogleFonts.playfairDisplay(
                                      color: Colors.white,
                                      fontSize: size.height * 0.045,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(duration: 900.ms)
                                  .slideY(
                                    begin: 0.3,
                                    end: 0,
                                    curve: Curves.easeOutCubic,
                                  ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: Colors.white,
                                    child: Icon(
                                      Icons.person,
                                      size: 18,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    state.model.author.name,
                                    style: GoogleFonts.lato(
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Colors.white70,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    state.model.publishedAt.toString(),
                                    style: GoogleFonts.lato(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // 📖 CONTENIDO HTML estilizado
                    BlogContentHTML(htmlContent: state.model.content),

                    // 💬 COMENTARIOS
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.08,
                        vertical: 30,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Comentarios",
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.black87,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 25),
                          _comment(
                            "María López",
                            "¡Increíble guía! Me ayudó muchísimo antes de viajar a Quito.",
                          ),
                          _comment(
                            "Carlos Rivera",
                            "Muy completa y bien explicada. El tip del clima fue clave.",
                          ),
                          _comment(
                            "Lucía Torres",
                            "Hermosas fotos y datos útiles, gracias por compartir.",
                          ),
                          const SizedBox(height: 25),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange.shade700,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 14,
                                ),
                              ),
                              icon: const Icon(Icons.edit, color: Colors.white),
                              label: Text(
                                "Agregar comentario",
                                style: GoogleFonts.lato(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
          }
          return Container();
        },
      ),
    );
  }

  Widget _comment(String name, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.orange.shade600,
            radius: 22,
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: GoogleFonts.lato(
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
