import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class A02PageUI extends StatefulWidget {
  const A02PageUI({super.key});

  @override
  State<A02PageUI> createState() => _A02PageUIState();
}

class _A02PageUIState extends State<A02PageUI> {
  static const pink = Color(0xFFF99BEE);
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _hidePass = true;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Widget _field(String hint, TextEditingController ctrl, {bool isPass = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: ctrl,
        obscureText: isPass ? _hidePass : false,
        style: GoogleFonts.outfit(fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.outfit(
            color: const Color(0xFF666666),
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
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

  Widget _line(bool left) {
    return Expanded(
      child: Container(
        height: 2,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: left ? [Colors.white, pink] : [pink, Colors.white],
          ),
        ),
      ),
    );
  }

  Widget _social(String asset, IconData fallback) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 52,
      height: 52,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFEDE7EE),
        shape: BoxShape.circle,
        border: Border.all(color: pink.withOpacity(0.6)),
      ),
      child: Image.asset(
        asset,
        errorBuilder: (_, __, ___) => Icon(fallback),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'Welcome to SAU',
              style: GoogleFonts.outfit(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF444444),
              ),
            ),
            Text(
              'ยินดีต้อนรับสู่มหาวิทยาลัยเอเชียอาคเนย์',
              style: GoogleFonts.notoSansThai(fontSize: 12),
            ),
            const SizedBox(height: 50),
            _field('Username , Email & Phone Number', _userCtrl),
            _field('Password', _passCtrl, isPass: true),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 8, top: 4),
                child: Text(
                  'Forgot Password ?',
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: pink,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {},
                child: Text(
                  'Sign in',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                const SizedBox(width: 30),
                _line(true),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('Or Sign up With',
                      style: GoogleFonts.outfit(fontSize: 12)),
                ),
                _line(false),
                const SizedBox(width: 30),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _social('assets/icon/google.png', Icons.g_mobiledata),
                _social('assets/icon/facebook.png', Icons.facebook),
                _social('assets/icon/apple.png', Icons.apple),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
