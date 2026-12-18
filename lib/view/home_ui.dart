import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'a01_page_ui.dart';
import 'b01_page_ui.dart';
class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  Widget _button(String text, Color color, Widget page) {
    return SizedBox(
      width: double.infinity,
      height: 100,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Text(
          text,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3A0650),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Image.asset(
                'assets/images/desk.png',
                height: 220,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox(
                  height: 220,
                  child: Icon(Icons.image, size: 64, color: Colors.white54),
                ),
              ),
              const SizedBox(height: 50),
              _button('Go to A Page', const Color(0xFFF99BEE), const A01PageUI()),
              const SizedBox(height: 50),
              _button('Go to B Page', const Color(0xFF1F41BB), const B01PageUI()),
            ],
          ),
        ),
      ),
    );
  }
}
