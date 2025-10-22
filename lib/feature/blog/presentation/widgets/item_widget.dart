import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/feature/blog/domain/entities/blog.dart';
import 'package:tavel_agency_landing/routes/router.gr.dart';

class CardItemBlogWidget extends StatefulWidget {
  final Post item;
  final int index;
  const CardItemBlogWidget({super.key, this.index = 0, required this.item});

  @override
  State<CardItemBlogWidget> createState() => _CardItemBlogWidgetState();
}

class _CardItemBlogWidgetState extends State<CardItemBlogWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(3, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Imagen destacada
              Stack(
                children: [
                  Image.network(
                    widget.item.featuredImageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 200,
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
                        height: 200,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/c2.jpg'),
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
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton(
                      icon: const Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              // Contenido
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.title,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        CircleAvatar(radius: 14, child: Icon(Icons.person)),
                        const SizedBox(width: 8),
                        Text(
                          widget.item.author.name,
                          style: GoogleFonts.lato(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "• ${widget.item.publishedAt}",
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.item.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lato(
                        fontSize: 15,
                        color: Colors.grey.shade800,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(
                          Icons.mode_comment_outlined,
                          color: Colors.orange.shade600,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Icon(
                          Icons.share_outlined,
                          color: Colors.orange.shade600,
                          size: 20,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            context.router.push(
                              BlogDetailRoute(model: widget.item),
                            );
                          },
                          child: Text(
                            "Leer más →",
                            style: GoogleFonts.lato(
                              color: Colors.orange.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 700.ms, delay: (widget.index * 150).ms)
        .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack);
  }
}
