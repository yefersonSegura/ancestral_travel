import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class RecommendedToursSection extends StatelessWidget {
  const RecommendedToursSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 700;

    final List<Map<String, String>> tours = [
      {
        'title': 'Cusco, Machu Picchu',
        'price': 'S/ 2,850',
        'days': 'Viaje de 5 días',
        'image':
            'https://media.istockphoto.com/id/636641586/photo/cusco-cathedral-in-peru.jpg?s=612x612&w=0&k=20&c=VbKhxI0JmaSY2IijgxpKdMWjdIZ0_l0EtTTGvoziIKs=',
      },
      {
        'title': 'Arequipa, Colca',
        'price': 'S/ 1,950',
        'days': 'Viaje de 4 días',
        'image':
            'https://media.tacdn.com/media/attractions-splice-spp-674x446/15/67/dd/fa.jpg',
      },
      {
        'title': 'Iquitos, Amazonía',
        'price': 'S/ 2,300',
        'days': 'Viaje de 6 días',
        'image':
            'https://media.istockphoto.com/id/1454581656/es/foto/vista-a%C3%A9rea-de-la-selva-amaz%C3%B3nica-en-per%C3%BA.jpg?s=612x612&w=0&k=20&c=g7cMB0eCcO9wLd4sFHEWJaGC9N_DtLlCwI0XKGEinZs=',
      },
      {
        'title': 'Puno, Lago Titicaca',
        'price': 'S/ 1,800',
        'days': 'Viaje de 3 días',
        'image':
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZpt8rsgNIGUAseUcuR8-8pKolR2RY1jHY93_T9nW1XIsOjN9U59IY4JX2xCWRNzZmHZw&usqp=CAU',
      },
    ];

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 60 : 100,
        horizontal: isMobile ? 20 : 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //  Título principal
          RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.playfairDisplay(
                    fontSize: isMobile ? 28 : 40,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    const TextSpan(text: "Los mejores "),
                    TextSpan(
                      text: "Tours Recomendados ",
                      style: TextStyle(color: Colors.orange.shade700),
                    ),
                    const TextSpan(text: "del Perú"),
                  ],
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack),

          const SizedBox(height: 14),

          Text(
                "Elige entre nuestras experiencias más populares y descubre la magia de cada rincón del Perú.",
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontSize: isMobile ? 16 : 18,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              )
              .animate()
              .fadeIn(duration: 1000.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 60),

          //  Tarjetas de tours
          LayoutBuilder(
            builder: (context, constraints) {
              final double maxWidth = constraints.maxWidth;
              final int crossAxisCount = maxWidth > 1100
                  ? 4
                  : maxWidth > 800
                  ? 3
                  : 2;

              return Wrap(
                spacing: 20,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: tours.map((tour) {
                  return Container(
                        width: maxWidth / crossAxisCount - 30,
                        constraints: const BoxConstraints(maxWidth: 260),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 10,
                              offset: const Offset(3, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Imagen del tour
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.network(
                                tour['image']!,
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            // Información
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tour['title']!,
                                    style: GoogleFonts.lato(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        tour['days']!,
                                        style: GoogleFonts.lato(
                                          color: Colors.grey.shade600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        tour['price']!,
                                        style: GoogleFonts.lato(
                                          color: Colors.orange.shade700,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        "4.8",
                                        style: GoogleFonts.lato(
                                          color: Colors.grey.shade700,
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
                      )
                      .animate()
                      .fadeIn(
                        duration: 900.ms,
                        delay: (tours.indexOf(tour) * 200).ms,
                      )
                      .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack);
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 40),

          //  Botón inferior
          Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade600,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  "Ver más tours",
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms, delay: 400.ms)
              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
        ],
      ),
    );
  }
}
