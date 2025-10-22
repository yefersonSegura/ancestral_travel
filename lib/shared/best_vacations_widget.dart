import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class BestVacationSection extends StatefulWidget {
  const BestVacationSection({super.key});

  @override
  State<BestVacationSection> createState() => _BestVacationSectionState();
}

class _BestVacationSectionState extends State<BestVacationSection> {
  final List<Map<String, String>> vacations = [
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
    {
      'title': 'Huaraz, Cordillera Blanca',
      'price': 'S/ 2,150',
      'days': 'Viaje de 5 días',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTo9W33Bl3CWzVdQr4KecZSXfk3sU7P7lL8HnZDRLgMFswAM5BlnenDc6l4gF33Lynptb0&usqp=CAU',
    },
    {
      'title': 'Paracas, Islas Ballestas',
      'price': 'S/ 950',
      'days': 'Viaje de 2 días',
      'image':
          'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/17/7c/b9/ba/photo0jpg.jpg?w=900&h=500&s=1',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.07,
        vertical: size.height * 0.1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //  TÍTULO PRINCIPAL
          RichText(
            text: TextSpan(
              style: GoogleFonts.playfairDisplay(
                color: Colors.black,
                fontSize: size.height * 0.05,
                fontWeight: FontWeight.bold,
              ),
              children: const [
                TextSpan(text: 'Mejores '),
                TextSpan(
                  text: 'Planes ',
                  style: TextStyle(color: Colors.orange),
                ),
                TextSpan(text: 'de Viaje'),
              ],
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),

          const SizedBox(height: 10),

          // SUBTÍTULO
          Text(
            'Planifica tus vacaciones perfectas con nuestra agencia de viajes.\nElige entre cientos de ofertas todo incluido.',
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(
              color: Colors.grey.shade700,
              fontSize: size.height * 0.022,
            ),
          ).animate().fadeIn(duration: 1000.ms, delay: 300.ms),

          const SizedBox(height: 50),

          //  TARJETAS DE PLANES
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(vacations.length, (index) {
                final v = vacations[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: _vacationCard(
                    v['image']!,
                    v['title']!,
                    v['price']!,
                    v['days']!,
                    index,
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 40),

          //  BOTÓN "Ver más"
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
                  "Ver más viajes",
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

  // TARJETA INDIVIDUAL
  Widget _vacationCard(
    String image,
    String title,
    String price,
    String days,
    int index,
  ) {
    return Container(
          width: 220,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(2, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen superior
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  image,
                  width: double.infinity,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.lato(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.flight_takeoff,
                          size: 16,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          days,
                          style: GoogleFonts.lato(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          price,
                          style: GoogleFonts.lato(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Row(
                          children: const [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amberAccent,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "4.5",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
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
        .fadeIn(duration: 800.ms, delay: (index * 150).ms)
        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack);
  }
}
