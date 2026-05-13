import 'package:flutter/material.dart';

class ModernSignInScreen extends StatefulWidget {
  const ModernSignInScreen({super.key});

  @override
  State<ModernSignInScreen> createState() => _ModernSignInScreenState();
}

class _ModernSignInScreenState extends State<ModernSignInScreen> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          buildWavyHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  buildTitle(),
                  const SizedBox(height: 6),
                  buildSubtitle(),
                  const SizedBox(height: 10),
                  buildAccentUnderline(),
                  const SizedBox(height: 36),
                  buildEmailField(),
                  const SizedBox(height: 24),
                  buildPasswordField(),
                  const SizedBox(height: 8),
                  buildForgotPassword(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          buildButtonRow()
        ],
      ),
    );
  }

  // ── Wavy Header ────────────────────────────────────────────────────────────

  Widget buildWavyHeader() {
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: screenHeight * 0.28,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: CustomPaint(
          painter: LoginTopPainter(),
        ),
      ),
    );
  }

  // ── Title & Subtitle ───────────────────────────────────────────────────────

  Widget buildTitle() {
    return const Text(
      'Sign In',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Color(0xFF3D3D3D),
      ),
    );
  }

  Widget buildSubtitle() {
    return const Text(
      'Sign in to your Registered Account.',
      style: TextStyle(
        fontSize: 13,
        color: Color(0xFF9E9E9E),
      ),
    );
  }

  Widget buildAccentUnderline() {
    return Container(
      width: 36,
      height: 3,
      decoration: BoxDecoration(
        color: const Color(0xFFE8715A),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  // ── Email Field ────────────────────────────────────────────────────────────

  Widget buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel('Email Address'),
        const SizedBox(height: 6),
        buildTextField(hint: 'smtechviral@gmail.com', obscure: false),
      ],
    );
  }

  // ── Password Field ─────────────────────────────────────────────────────────

  Widget buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel('Password'),
        const SizedBox(height: 6),
        buildPasswordTextField(),
      ],
    );
  }

  Widget buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: const Text(
          'Forgot Password?',
          style: TextStyle(
            color: Color(0xFFE8715A),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  // ── Buttons Row ────────────────────────────────────────────────────────────

  Widget buildButtonRow() {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 16, 28, 40),

      child: Row(
        children: [
          Expanded(child: buildSignUpButton()),
          const SizedBox(width: 16),
          Expanded(child: buildSignInButton()),
        ],
      ),
    );
  }

  Widget buildSignUpButton() {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFE8715A), width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: const Text(
        'SIGN UP',
        style: TextStyle(
          color: Color(0xFFE8715A),
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget buildSignInButton() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF1A08B), Color(0xFFE8715A)],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8715A).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: const Text(
          'SIGN IN',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  // ── Reusable Helpers ───────────────────────────────────────────────────────

  Widget buildFieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF3D3D3D),
      ),
    );
  }

  Widget buildTextField({required String hint, required bool obscure}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(fontSize: 14, color: Colors.black),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
        isDense: true,
        contentPadding: const EdgeInsets.only(bottom: 8),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFE8715A), width: 1.5),
        ),
      ),
    );
  }

  Widget buildPasswordTextField() {
    return SizedBox(
      height: 40, // control overall height
      child: TextField(
        obscureText: _obscurePassword,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.black,
        ),
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: '••••••••••',
          hintStyle: const TextStyle(
            color: Color(0xFFBDBDBD),
            fontSize: 18,
            letterSpacing: 3,
          ),

          // REMOVE EXTRA BOTTOM SPACE
          isCollapsed: true,
          contentPadding: const EdgeInsets.only(
            top: 8,
            bottom: 8,
          ),

          suffixIconConstraints: const BoxConstraints(
            minHeight: 20,
            minWidth: 20,
          ),

          suffixIcon: GestureDetector(
            onTap: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            child: Icon(
              _obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: const Color(0xFFE8715A),
              size: 20,
            ),
          ),

          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: Color(0xFFE0E0E0),
              width: 1,
            ),
          ),

          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: Color(0xFFE8715A),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }}

// ── Wavy Background Painter ────────────────────────────────────────────────

class LoginTopPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFB38A), Color(0xFFFF8E8E)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.72, size.height * 0.78,
        size.width * 0.50, size.height * 0.62,
      )
      ..quadraticBezierTo(
        size.width * 0.18, size.height * 0.30,
        0, size.height * 0.42,
      )
      ..close();

    canvas.drawPath(path, paint);

    final overlayPaint = Paint()..color = Colors.white.withOpacity(0.08);

    final overlayPath = Path()
      ..moveTo(size.width * 0.18, 0)
      ..quadraticBezierTo(
        size.width * 0.38, size.height * 0.12,
        size.width * 0.30, size.height * 0.34,
      )
      ..quadraticBezierTo(
        size.width * 0.58, size.height * 0.20,
        size.width * 0.78, size.height * 0.42,
      )
      ..lineTo(size.width * 0.60, size.height * 0.52)
      ..quadraticBezierTo(
        size.width * 0.34, size.height * 0.28,
        size.width * 0.10, size.height * 0.16,
      )
      ..close();

    canvas.drawPath(overlayPath, overlayPaint);

    final glowPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 35);

    canvas.drawCircle(
      Offset(size.width * 0.82, size.height * 0.18),
      65,
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}