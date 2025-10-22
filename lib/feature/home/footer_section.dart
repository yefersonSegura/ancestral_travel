import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FooterSection extends StatefulWidget {
  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width < 1000;
    final isMobile = size.width < 600;

    return Container(
      width: double.infinity,
      color: const Color(0xFF111111),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : size.width * 0.08,
        vertical: isMobile ? 40 : size.height * 0.06,
      ),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          // Filas adaptables de columnas
          Wrap(
            spacing: 40,
            runSpacing: 30,
            alignment: isMobile
                ? WrapAlignment.center
                : WrapAlignment.spaceBetween,
            children: [
              _footerColumn(
                title: "Desarrollado por",
                children: [_footerText("PeruTravel Studio")],
              ),
              _footerColumn(
                title: "Centro de atención",
                children: [
                  _footerText("Call Center Internacional"),
                  _footerText("+51 900 123 456"),
                ],
              ),
              _footerColumn(
                title: "Suscríbete a nuestro boletín",
                children: [_newsletterField(isMobile)],
              ),
              _footerColumn(
                title: "Descarga nuestra app móvil",
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        FontAwesomeIcons.googlePlay,
                        color: Colors.white70,
                        size: 18,
                      ),
                      SizedBox(width: 12),
                      Icon(
                        FontAwesomeIcons.appStoreIos,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Línea divisoria
          Divider(color: Colors.white.withOpacity(0.15), thickness: 1),

          const SizedBox(height: 20),

          //  Sección inferior responsive
          Column(
            crossAxisAlignment: isMobile
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.stretch,
            children: [
              if (!isMobile)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_footerLinks(), _copyrightText(), _socialRow()],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _footerLinks(),
                    const SizedBox(height: 10),
                    _copyrightText(),
                    const SizedBox(height: 10),
                    _socialRow(),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Título de columna + contenido
  Widget _footerColumn({
    required String title,
    required List<Widget> children,
  }) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  //  Texto base
  Widget _footerText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: GoogleFonts.lato(color: Colors.white70, fontSize: 14),
      ),
    );
  }

  //  Campo de suscripción adaptativo
  Widget _newsletterField(bool isMobile) {
    return Container(
      width: isMobile ? 260 : 300,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          const Icon(Icons.email_outlined, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: GoogleFonts.lato(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: "Correo electrónico",
                hintStyle: GoogleFonts.lato(color: Colors.white54),
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.orangeAccent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              "Unirme",
              style: GoogleFonts.lato(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //  Enlaces inferiores
  Widget _footerLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _footerText("Política de Privacidad"),
        const SizedBox(width: 20),
        _footerText("Cookies"),
      ],
    );
  }

  //  Texto de derechos
  Widget _copyrightText() {
    return Text(
      "© 2025 Todos los derechos reservados",
      style: GoogleFonts.lato(color: Colors.white70, fontSize: 13),
    );
  }

  //  Redes sociales
  Widget _socialRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _footerText("Conéctate con nosotros"),
        const SizedBox(width: 10),
        _socialIcon(FontAwesomeIcons.twitter),
        const SizedBox(width: 10),
        _socialIcon(FontAwesomeIcons.instagram),
        const SizedBox(width: 10),
        _socialIcon(FontAwesomeIcons.facebookF),
      ],
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white12, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white70, size: 15),
    );
  }
}
