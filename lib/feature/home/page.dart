import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/feature/blog/presentation/view/blog_section.dart';
import 'package:tavel_agency_landing/feature/home/footer_section.dart';
import 'package:tavel_agency_landing/feature/home/TestimonialsSection.dart';
import 'package:tavel_agency_landing/feature/home/experience_highlights.dart';
import 'package:tavel_agency_landing/feature/home/recommended_tours_section.dart';
import 'package:tavel_agency_landing/routes/router.gr.dart';
import 'package:tavel_agency_landing/shared/best_vacations_widget.dart';
import 'package:tavel_agency_landing/shared/crads_widgets.dart';
import 'package:tavel_agency_landing/shared/destinations_widget.dart';

@RoutePage()
class HomeApp extends StatefulWidget {
  const HomeApp({super.key});

  @override
  State<HomeApp> createState() => _HomeAppState();
}

class _HomeAppState extends State<HomeApp>
    with SingleTickerProviderStateMixin {
  bool showBackground = false;
  bool showTitle = false;
  bool showMainContent = false;
  String currentBackground = "assets/fn2.jpg";
  final ScrollController _scrollController = ScrollController();
  double scrollOffset = 0;
  bool isScrolledDown = false;

  @override
  void initState() {
    super.initState();

    // 1️ Fase 1: Aparece el fondo
    Future.delayed(500.ms, () {
      setState(() => showBackground = true);

      // 2️ Fase 2: Luego de 2.5s aparece el título “PERU”
      Future.delayed(2500.ms, () {
        setState(() => showTitle = true);

        // 3 Fase 3: Luego de 3s se desvanece el título
        Future.delayed(3500.ms, () {
          setState(() => showTitle = false);

          // 4️ Fase 4: Aparece el resto del contenido
          Future.delayed(1200.ms, () {
            setState(() => showMainContent = true);
          });
        });
      });
    });
    _scrollController.addListener(() {
      // Si el scroll bajó más de 50 píxeles, por ejemplo
      if (_scrollController.offset > 50 && !isScrolledDown) {
        setState(() {
          isScrolledDown = true;
        });
        debugPrint("⬇️ Usuario hizo scroll hacia abajo");
      }
      // Si vuelve arriba
      else if (_scrollController.offset <= 50 && isScrolledDown) {
        setState(() {
          isScrolledDown = false;
        });
        debugPrint("⬆️ Usuario volvió al inicio");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: showMainContent ? Colors.white : Colors.black,
      appBar: showMainContent
          ? PreferredSize(
              preferredSize: Size(0, 60),
              child: _buildTopMenu(size),
            )
          : PreferredSize(preferredSize: Size(0, 60), child: Container()),
      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollUpdateNotification) {
            setState(() {
              scrollOffset = notification.metrics.pixels;
            });
          }
          return true;
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: size.height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    //  FONDO animado
                    if (showBackground)
                      Image.asset(
                            currentBackground,
                            key: ValueKey(
                              currentBackground,
                            ), // fuerza reinicio de la animación
                            fit: BoxFit.cover,
                          )
                          .animate(
                            onPlay: (controller) => controller.forward(
                              from: 0,
                            ), // vuelve a reproducir
                          )
                          .fadeIn(duration: 2000.ms)
                          .scale(
                            begin: const Offset(1.1, 1.1),
                            end: const Offset(1, 1),
                            duration: 2000.ms,
                            curve: Curves.easeInOutCubic,
                          ),
                    // Degradado inferior (ligero contraste)
                    if (showBackground)
                      Positioned.fill(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black45, Colors.transparent],
                              begin: Alignment.bottomCenter,
                              end: Alignment.center,
                            ),
                          ),
                        ),
                      ),
                    // Title
                    if (showTitle)
                      Center(
                        child:
                            TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  duration: const Duration(milliseconds: 2000),
                                  curve: Curves.easeInOutCubic,
                                  builder: (context, value, child) {
                                    final brightness = value.clamp(0.0, 1.0);
                                    return Opacity(
                                      opacity: brightness,
                                      child: Transform.scale(
                                        scale: 1 + (0.05 * brightness),
                                        child: Text(
                                          'ANCESTRAL',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.playfairDisplay(
                                            color: Colors.white,
                                            fontSize: size.height * 0.18,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 8,
                                            shadows: [
                                              Shadow(
                                                color: Colors.white.withOpacity(
                                                  0.6 * brightness,
                                                ),
                                                offset: const Offset(0, 0),
                                                blurRadius: 25 * brightness,
                                              ),
                                              const Shadow(
                                                color: Colors.black87,
                                                offset: Offset(0, 0),
                                                blurRadius: 25,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                )
                                .animate()
                                .then(delay: 2200.ms)
                                .fadeOut(
                                  duration: 1800.ms,
                                  curve: Curves.easeOutCubic,
                                )
                                .scale(
                                  begin: const Offset(1, 1),
                                  end: const Offset(0.95, 0.95),
                                  duration: 1800.ms,
                                  curve: Curves.easeOutCubic,
                                ),
                      ),
                    Container(color: Colors.black.withOpacity(0.3)),
                    if (showMainContent) ...[
                      // _buildTopMenu(size),
                      _buildMainSection(size),
                      Positioned(
                            bottom: -120,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 350,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.white.withValues(alpha: 0.3),
                                    Colors.white,
                                  ],
                                  stops: [0.0, 0.3, 0.7, 1.0],
                                ),
                              ),
                              child: Image.asset(
                                "assets/nuve.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 1000.ms, delay: 800.ms)
                          .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
                      Positioned(
                            bottom: -2,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.white.withValues(alpha: 0.3),
                                    Colors.white,
                                  ],
                                  stops: [0.0, 0.3, 0.7, 1.0],
                                ),
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 1000.ms, delay: 800.ms)
                          .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
                    ],
                  ],
                ),
              ),
              if (showMainContent) ...[
                DestinationSection(),
                ExperienceHighlights(),
                BestVacationSection(),
                RecommendedToursSection(),
                TestimonialsSection(),
                BlogFeedSection(),
                FooterSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // MENÚ SUPERIOR
  Widget _buildTopMenu(Size size) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.05,
        vertical: size.height * 0.01,
      ),
      color: isScrolledDown
          ? Colors.black.withValues(alpha: 0.3)
          : Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Ancestral",
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size.height * 0.04,
              letterSpacing: 1.5,
            ),
          ).animate().fadeIn(duration: 1000.ms),

          Row(
            children: [
              _menuItem("Explora"),
              _menuItem("Destinos"),
              _menuItem("Sobre nosotros"),
              _menuItem("Contacto"),
              const SizedBox(width: 20),
              const Icon(Icons.search, color: Colors.white, size: 26),
              const SizedBox(width: 16),
              InkWell(onTap: (){
                context.router.replace(LoginRoute());
              },child: const Icon(Icons.person_outline, color: Colors.white, size: 26)),
            ],
          ).animate().fadeIn(duration: 1200.ms, delay: 400.ms),
        ],
      ),
    );
  }

  // SECCIÓN COMPLETA (Texto a la izquierda, tarjetas a la derecha)
  Widget _buildMainSection(Size size) {
    return Positioned(
      top: size.height * 0.30,
      left: size.width * 0.05,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bloque de texto a la izquierda
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                      'Explora nuestras maravillas',
                      style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: size.height * 0.06,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 1000.ms)
                    .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),

                const SizedBox(height: 12),

                Text(
                  'Desde los Andes hasta la Amazonía, descubre paisajes, cultura\n'
                  'y experiencias únicas que solo el Perú puede ofrecer.\n'
                  'Vive un viaje que despertará todos tus sentidos.',
                  style: GoogleFonts.lato(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: size.height * 0.025,
                    height: 1.5,
                  ),
                ).animate().fadeIn(duration: 1000.ms, delay: 400.ms),

                const SizedBox(height: 24),

                OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                      ),
                      child: Text(
                        'Explorar ahora',
                        style: GoogleFonts.lato(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: size.height * 0.022,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 1000.ms, delay: 800.ms)
                    .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
              ],
            ),
          ),
          const SizedBox(width: 60),
          //Tarjetas alineadas al costado derecho
          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.only(top: size.height * 0.10),
              child: SizedBox(
                height: 320, // altura visible del carrusel
                child: HorizontalCardCarousel(
                  onTap: (url) {
                    setState(() {
                      showBackground = false;
                      currentBackground = url;
                      showBackground = true;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 ÍTEMS DEL MENÚ
  Widget _menuItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Text(
          text,
          style: GoogleFonts.lato(
            color: Colors.white.withOpacity(0.9),
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
