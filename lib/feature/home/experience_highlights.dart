import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class ExperienceHighlights extends StatelessWidget {
  const ExperienceHighlights({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 700;

    final List<Map<String, dynamic>> highlights = [
      {
        "icon": Icons.terrain,
        "title": "Naturaleza",
        "desc": "Selva, montañas y desiertos únicos.",
      },
      {
        "icon": Icons.beach_access,
        "title": "Playas",
        "desc": "Costa dorada y mares cálidos todo el año.",
      },
      {
        "icon": Icons.temple_buddhist,
        "title": "Cultura milenaria",
        "desc": "Riqueza histórica y tradiciones vivas.",
      },
      {
        "icon": Icons.restaurant_menu,
        "title": "Gastronomía",
        "desc": "Sabores premiados a nivel mundial.",
      },
      {
        "icon": Icons.hiking,
        "title": "Aventura",
        "desc": "Trekking, escalada y deportes extremos.",
      },
    ];

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 60 : 100,
        horizontal: isMobile ? 20 : 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Título
          Text(
                "Descubre el Perú a tu manera",
                style: GoogleFonts.playfairDisplay(
                  fontSize: isMobile ? 28 : 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack),

          const SizedBox(height: 16),

          Text(
                "Explora experiencias únicas que combinan cultura, naturaleza y aventura en cada rincón del Perú.",
                style: GoogleFonts.lato(
                  color: Colors.grey.shade700,
                  fontSize: isMobile ? 16 : 18,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(duration: 900.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 50),

          // Íconos
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: highlights.map((item) {
              return Container(
                    width: isMobile ? 140 : 180,
                    padding: const EdgeInsets.all(22),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.orangeAccent.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            item["icon"],
                            color: Colors.orangeAccent.shade700,
                            size: isMobile ? 36 : 44,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          item["title"],
                          style: GoogleFonts.lato(
                            fontWeight: FontWeight.bold,
                            fontSize: isMobile ? 16 : 18,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item["desc"],
                          style: GoogleFonts.lato(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(
                    duration: 800.ms,
                    delay: (highlights.indexOf(item) * 200).ms,
                  )
                  .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack);
            }).toList(),
          ),
        ],
      ),
    );
  }
}
