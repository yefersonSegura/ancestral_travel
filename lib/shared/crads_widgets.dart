import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/shared/lugares.dart';

class HorizontalCardCarousel extends StatefulWidget {
  final Function(String imagePath)? onTap;

  const HorizontalCardCarousel({super.key, this.onTap});

  @override
  State<HorizontalCardCarousel> createState() => _HorizontalCardCarouselState();
}

class _HorizontalCardCarouselState extends State<HorizontalCardCarousel> {
  final ScrollController _controller = ScrollController();

  void _scrollLeft() {
    _controller.animateTo(
      _controller.offset - 250, // desplaza hacia la izquierda
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollRight() {
    _controller.animateTo(
      _controller.offset + 250, // desplaza hacia la derecha
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Lugares> list = [
      Lugares(url: 'assets/c1.jpg', name: 'Bosques'),
      Lugares(url: 'assets/c2.jpg', name: 'lagos'),
      Lugares(url: 'assets/c3.jpg', name: 'playas'),
      Lugares(url: 'assets/c4.jpg', name: 'Naturaleza'),
      Lugares(url: 'assets/c5.jpg', name: 'Cultura'),
      Lugares(url: 'assets/c6.jpg', name: 'Aventura'),
    ];
    return Stack(
      children: [
        //  Carrusel con scroll horizontal
        ListView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          children: List.generate(list.length, (index) {
            final time = index * 500;
            return InkWell(
              onTap: () => widget.onTap!(list[index].url),
              child: Padding(
                padding: EdgeInsetsGeometry.only(right: 20),
                child: Hero(
                  tag: index,
                  child: _travelCard(
                    list[index].url,
                    list[index].name,
                    Duration(milliseconds: time),
                  ),
                ),
              ),
            );
          }),
        ),

        //  Botón izquierdo
        Positioned(
          bottom: 10,
          left: 0,
          top: 10,
          child: _navButton(Icons.arrow_back_ios_new, _scrollLeft),
        ),

        // Botón derecho
        Positioned(
          bottom: 10,
          right: 0,
          top: 10,
          child: _navButton(Icons.arrow_forward_ios, _scrollRight),
        ),
      ],
    );
  }

  //  Botón de navegación
  Widget _navButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.4)),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  // Tarjeta reutilizable
  Widget _travelCard(String path, String title, Duration delay) {
    return Container(
          width: 200,
          height: 280,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(4, 4),
              ),
            ],
            image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(20),
                    ),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 16,
                child: Text(
                  title,
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 800.ms, delay: delay)
        .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack)
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }
}
