import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class DestinationSection extends StatefulWidget {
  const DestinationSection({super.key});

  @override
  State<DestinationSection> createState() => _DestinationSectionState();
}

class _DestinationSectionState extends State<DestinationSection> {
  final List<Map<String, String>> destinations = [
    {
      'title': 'Montañas',
      'image':
          'assets/01.jpg',
    },
    {
      'title': 'Amazonas',
      'image':
          'assets/02.jpg',
    },
    {
      'title': 'Complejos turísticos',
      'image':
          'assets/03.jpg',
    },
    {
      'title': 'Aventuras',
      'image':
          'assets/04.jpg',
    },
    
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Stack(
      children: [
        //  Fondo principal
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.08,
            vertical: size.height * 0.1,
          ),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //  TÍTULO PRINCIPAL
              RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.black,
                        fontSize: size.height * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        const TextSpan(text: "Busca "),
                        TextSpan(
                          text: "Tú Mejor ",
                          style: TextStyle(color: Colors.orange.shade600),
                        ),
                        const TextSpan(text: "Destino"),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack),

              const SizedBox(height: 10),

              // SUBTÍTULO
              Text(
                "Tenemos más de 2000 destinos para que elijas",
                style: GoogleFonts.lato(
                  color: Colors.grey.shade700,
                  fontSize: size.height * 0.025,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 1000.ms, delay: 200.ms),

              const SizedBox(height: 40),

              //  CAMPO DE BÚSQUEDA
              Container(
                    width: size.width * 0.5,
                    height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey.shade50,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: Colors.grey),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Busca tu destino",
                              border: InputBorder.none,
                              hintStyle: GoogleFonts.lato(
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 1000.ms, delay: 400.ms)
                  .slideY(begin: 0.2, end: 0),

              const SizedBox(height: 60),

              //  TARJETAS DE DESTINOS
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(destinations.length, (index) {
                    final dest = destinations[index];
                    final rotation = (index.isEven ? -0.05 : 0.05);

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Transform.rotate(
                        angle: rotation,
                        child:
                            Container(
                                  width: 220,
                                  height: 260,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    image: DecorationImage(
                                      image: AssetImage(dest['image']!),
                                      fit: BoxFit.cover,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.25),
                                        blurRadius: 12,
                                        offset: const Offset(5, 5),
                                      ),
                                    ],
                                  ),
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              bottom: Radius.circular(25),
                                            ),
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.black.withOpacity(0.85),
                                            Colors.transparent,
                                          ],
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          dest['title']!,
                                          style: GoogleFonts.lato(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .animate()
                                .fadeIn(
                                  duration: 700.ms,
                                  delay: (index * 150).ms,
                                )
                                .slideY(
                                  begin: 0.2,
                                  end: 0,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
