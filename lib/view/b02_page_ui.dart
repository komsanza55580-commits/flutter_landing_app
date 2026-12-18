import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'b03_page_ui.dart';
class B02PageUI extends StatefulWidget {
  const B02PageUI({super.key});

  @override
  State<B02PageUI> createState() => _B02PageUIState();
}

class _B02PageUIState extends State<B02PageUI> {
  static const blue = Color(0xFF1F41BB);
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _hidePass = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Widget _field(String hint, TextEditingController ctrl, {bool isPass = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 26),
      child: TextField(
        controller: ctrl,
        obscureText: isPass ? _hidePass : false,
        style: GoogleFonts.poppins(fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              GoogleFonts.poppins(color: const Color(0xFF626262), fontSize: 15),
          filled: true,
          fillColor: const Color(0xFFF1F4FF),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: blue, width: 2),
          ),
          suffixIcon: isPass
              ? IconButton(
                  icon: Icon(_hidePass ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey),
                  onPressed: () => setState(() => _hidePass = !_hidePass),
                )
              : null,
        ),
      ),
    );
  }

  Widget _social(String asset, IconData fallback) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      width: 60,
      height: 44,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFECECEC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset(asset, errorBuilder: (_, __, ___) => Icon(fallback)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -150,
            right: -120,
            child: Container(
              width: 380,
              height: 380,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFF7F8FF),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text('Login here',
                      style: GoogleFonts.poppins(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: blue)),
                  const SizedBox(height: 28),
                  Text(
                    'Welcome back you’ve\nbeen missed!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w600, height: 1.5),
                  ),
                  const SizedBox(height: 60),
                  _field('Email', _emailCtrl),
                  _field('Password', _passCtrl, isPass: true),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text('Forgot your password?',
                        style: GoogleFonts.poppins(
                            color: blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: blue.withOpacity(0.3),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {},
                      child: Text('Sign in',
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const B03PageUI()),
                      );
                    },
                    child: Text('Create new account',
                        style: GoogleFonts.poppins(
                            color: const Color(0xFF494949),
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                  ),
                  const SizedBox(height: 70),
                  Text('Or continue with',
                      style: GoogleFonts.poppins(
                          color: blue,
                          fontWeight: FontWeight.w600,
                          fontSize: 14)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _social('assets/icon/google_black.png', Icons.g_mobiledata),
                      _social('assets/icon/facebook_black.png', Icons.facebook),
                      _social('assets/icon/apple_black.png', Icons.apple),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
