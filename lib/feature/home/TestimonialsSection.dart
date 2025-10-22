import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 700;

    final List<Map<String, String>> testimonials = [
      {
        "name": "María López",
        "image":
            "https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=400&q=80",
        "text":
            "¡Una experiencia increíble! Visitar Machu Picchu fue un sueño hecho realidad. Todo estuvo perfectamente organizado.",
        "location": "Cusco, Perú"
      },
      {
        "name": "José Ramírez",
        "image":
            "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80",
        "text":
            "El tour a la selva amazónica fue fascinante. Me encantó la comida, la hospitalidad y el contacto con la naturaleza.",
        "location": "Iquitos, Perú"
      },
      {
        "name": "Camila Torres",
        "image":
            "https://images.unsplash.com/photo-1599566150163-29194dcaad36?auto=format&fit=crop&w=400&q=80",
        "text":
            "Arequipa es una joya. Los paisajes del Cañón del Colca son impresionantes, y el guía fue muy profesional.",
        "location": "Arequipa, Perú"
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 60 : 100,
        horizontal: isMobile ? 20 : 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.grey.shade100],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //  Título principal
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.playfairDisplay(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 28 : 40,
              ),
              children: [
                const TextSpan(text: "Lo que dicen "),
                TextSpan(
                  text: "nuestros viajeros",
                  style: TextStyle(color: Colors.orange.shade700),
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack),

          const SizedBox(height: 14),

          Text(
            "Miles de visitantes han vivido experiencias inolvidables con nosotros.",
            style: GoogleFonts.lato(
              fontSize: isMobile ? 16 : 18,
              color: Colors.grey.shade700,
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(duration: 1000.ms, delay: 200.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 60),

          //  Testimonios
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: testimonials.map((item) {
              return Container(
                width: isMobile ? size.width * 0.85 : 320,
                padding: const EdgeInsets.all(24),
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(item["image"]!),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item["text"]!,
                      style: GoogleFonts.lato(
                        fontSize: 15,
                        color: Colors.grey.shade800,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      item["name"]!,
                      style: GoogleFonts.lato(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item["location"]!,
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms, delay: (testimonials.indexOf(item) * 250).ms)
                  .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack);
            }).toList(),
          ),

          const SizedBox(height: 50),

          //  Botón inferior
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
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
              "Ver más opiniones",
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 800.ms, delay: 500.ms)
              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
        ],
      ),
    );
  }
}
