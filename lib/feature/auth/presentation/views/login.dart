import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tavel_agency_landing/routes/router.gr.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _remember = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 900;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fondo con imagen + animación suave
          Positioned.fill(
            child:
                Image.asset(
                      // Selva amazónica suave
                      'assets/c6.jpg',
                      fit: BoxFit.cover,
                    )
                    .animate(onPlay: (c) => c.forward(from: 0))
                    .fadeIn(duration: 1200.ms)
                    .scale(
                      begin: const Offset(1.08, 1.08),
                      end: const Offset(1, 1),
                      duration: 2800.ms,
                      curve: Curves.easeOutCubic,
                    ),
          ),

          // Overlay para contraste
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black87, Colors.black54, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),

          // Contenido
          SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 60,
                  vertical: isMobile ? 20 : 40,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: isMobile ? _mobileLayout(size) : _desktopLayout(size),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== Desktop / Tablet grande: panel izquierdo con marca + panel derecho con el formulario
  Widget _desktopLayout(Size size) {
    return Row(
      children: [
        // Panel izquierdo (branding)
        Expanded(
          child: Container(
            height: 560,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: Colors.white10),
            ),
            child: Stack(
              children: [
                // Neblina suave arriba
                Positioned(
                  top: -40,
                  left: -30,
                  child: _softBlob(160, Colors.white.withOpacity(0.08)),
                ),
                // Neblina suave abajo
                Positioned(
                  bottom: -30,
                  right: -20,
                  child: _softBlob(200, Colors.orange.withOpacity(0.10)),
                ),

                Padding(
                  padding: const EdgeInsets.all(34.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                            'Ancestral',
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 42,
                              letterSpacing: 1.2,
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 900.ms)
                          .slideY(begin: .2, end: 0),

                      const SizedBox(height: 16),
                      Text(
                        'Inicia sesión para continuar tu aventura.\n'
                        'Descubre los rincones más impresionantes del Perú: desde las cumbres de los Andes hasta la magia de la Amazonía.\n'
                        'Guarda tus lugares favoritos, planifica tus próximas rutas y comparte tus experiencias con una comunidad que ama viajar tanto como tú.\n'
                        'Tu historia comienza aquí — donde cada destino cuenta una leyenda.',
                        style: GoogleFonts.lato(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ).animate().fadeIn(duration: 900.ms, delay: 200.ms),

                      const Spacer(),

                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _chip('Naturaleza'),
                          _chip('Gastronomía'),
                          _chip('Aventura'),
                          _chip('Cultura'),
                          _chip('Playas'),
                        ],
                      ).animate().fadeIn(duration: 900.ms, delay: 300.ms),

                      const SizedBox(height: 18),
                    ],
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 900.ms).slideX(begin: -.1, end: 0),
        ),

        const SizedBox(width: 28),

        // Panel derecho (formulario)
        Expanded(child: _formCard()),
      ],
    );
  }

  // ===== Mobile: tarjeta centrada
  Widget _mobileLayout(Size size) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'PeruTravel',
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 36,
            letterSpacing: 1.2,
          ),
        ).animate().fadeIn(duration: 900.ms).slideY(begin: .2, end: 0),
        const SizedBox(height: 16),
        Text(
          'Bienvenida de nuevo.\nPlanifiquemos tu próxima aventura.',
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            color: Colors.white70,
            fontSize: 15,
            height: 1.6,
          ),
        ).animate().fadeIn(duration: 900.ms, delay: 150.ms),

        const SizedBox(height: 24),
        _formCard().animate().fadeIn(duration: 900.ms, delay: 200.ms),
      ],
    );
  }

  // ===== Tarjeta del formulario
  Widget _formCard() {
    return Container(
      height: 560,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Inicia sesión',
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 22),

          _label('Correo electrónico'),
          const SizedBox(height: 8),
          _textField(
            controller: _emailCtrl,
            hint: 'tu@correo.com',
            keyboard: TextInputType.emailAddress,
            icon: Icons.email_outlined,
          ),

          const SizedBox(height: 16),

          _label('Contraseña'),
          const SizedBox(height: 8),
          _textField(
            controller: _passCtrl,
            hint: 'Tu contraseña',
            obscure: _obscure,
            icon: Icons.lock_outline,
            trailing: IconButton(
              icon: Icon(
                _obscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Checkbox(
                value: _remember,
                onChanged: (v) => setState(() => _remember = v ?? false),
                visualDensity: VisualDensity.compact,
              ),
              const SizedBox(width: 4),
              Text(
                'Recuérdame',
                style: GoogleFonts.lato(color: Colors.grey.shade700),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  '¿Olvidaste tu contraseña?',
                  style: GoogleFonts.lato(
                    color: Colors.orange.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Botón iniciar sesión
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                context.router.replace(HomeApp());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 8,
                shadowColor: Colors.orange.withOpacity(0.4),
              ),
              child: Text(
                'Iniciar sesión',
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ).animate().scale(
            begin: const Offset(.98, .98),
            end: const Offset(1, 1),
            duration: 300.ms,
          ),

          const SizedBox(height: 16),

          // O divider
          Row(
            children: [
              Expanded(child: Divider(color: Colors.grey.shade300)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'o continúa con',
                  style: GoogleFonts.lato(color: Colors.grey.shade600),
                ),
              ),
              Expanded(child: Divider(color: Colors.grey.shade300)),
            ],
          ),

          const SizedBox(height: 14),

          // Botones sociales
          Row(
            children: [
              Expanded(
                child: _socialButton(icon: Icons.g_mobiledata, label: 'Google'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _socialButton(icon: Icons.facebook, label: 'Facebook'),
              ),
            ],
          ),

          const Spacer(),

          // Registro
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '¿No tienes cuenta?',
                style: GoogleFonts.lato(color: Colors.grey.shade700),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Crear una cuenta',
                  style: GoogleFonts.lato(
                    color: Colors.orange.shade700,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===== Helpers UI
  Widget _label(String t) => Text(
    t,
    style: GoogleFonts.lato(
      color: Colors.grey.shade800,
      fontWeight: FontWeight.w600,
      letterSpacing: .2,
    ),
  );

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    TextInputType? keyboard,
    IconData? icon,
    Widget? trailing,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.lato(color: Colors.grey.shade500),
        prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
        suffixIcon: trailing,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.orange.shade600, width: 1.4),
        ),
      ),
      style: GoogleFonts.lato(color: Colors.black87),
    );
  }

  Widget _socialButton({required IconData icon, required String label}) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.grey.shade300),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black87),
          const SizedBox(width: 10),
          Text(
            label,
            style: GoogleFonts.lato(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(
        text,
        style: GoogleFonts.lato(color: Colors.white.withOpacity(.9)),
      ),
    );
  }

  Widget _softBlob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size),
        boxShadow: [BoxShadow(color: color, blurRadius: 60, spreadRadius: 30)],
      ),
    );
  }
}
