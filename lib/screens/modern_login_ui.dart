import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ModernLoginScreen extends StatefulWidget {
  const ModernLoginScreen({super.key});

  @override
  State<ModernLoginScreen> createState() => _ModernLoginScreenState();
}

class _ModernLoginScreenState extends State<ModernLoginScreen> {
  bool _rememberMe = false;
  bool _obscurePassword = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  static const Color primaryBlue = Color(0xFF3c66ca);
  static const Color inputBorder = Color(0xFFE0E0E0);
  static const Color hintText = Color(0xFF9E9E9E);
  static const Color labelText = Color(0xFF757575);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── 1. BACKGROUND IMAGE ───────────────────────────────────────────────────
  Widget buildBg(double height) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: height * 0.95,
      child: Image.asset(
        'assets/images/bg.png',
        fit: BoxFit.cover,
      ),
    );
  }

  // ── 2. BACK BUTTON ────────────────────────────────────────────────────────
  Widget buildBackButton() {
    return Positioned(
      top: 60,
      left: 16,
      child: GestureDetector(
        onTap: () => Navigator.maybePop(context),
        child: Row(
          children: [
            const Icon(Icons.chevron_left, color: Colors.white, size: 18),
            const SizedBox(width: 2),
            Text(
              'Back',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── 3. TITLE ──────────────────────────────────────────────────────────────
  Widget buildTitle() {
    return Center(
      child: Text(
        'Welcome back',
        style: GoogleFonts.poppins(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: primaryBlue,
        ),
      ),
    );
  }

  // ── 4. LABEL ──────────────────────────────────────────────────────────────
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: labelText,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  // ── 5. TEXT FIELD ─────────────────────────────────────────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          fontSize: 14,
          color: const Color(0xFF9E9E9E),
        ),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF3D5AFE), width: 1.5),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  // ── 6. EMAIL FIELD ────────────────────────────────────────────────────────
  Widget buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Email'),
        const SizedBox(height: 6),
        _buildTextField(
          controller: _emailController,
          hintText: 'Enter your email',
          keyboardType: TextInputType.emailAddress,
        ),
      ],
    );
  }

  // ── 7. PASSWORD FIELD ─────────────────────────────────────────────────────
  Widget buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Password'),
        const SizedBox(height: 6),
        _buildTextField(
          controller: _passwordController,
          hintText: 'Enter your password',
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: hintText,
              size: 20,
            ),
            onPressed: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
      ],
    );
  }

  // ── 8. REMEMBER ME + FORGOT PASSWORD ─────────────────────────────────────
  Widget buildRememberForgot() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: _rememberMe,
                onChanged: (val) =>
                    setState(() => _rememberMe = val ?? false),
                activeColor: primaryBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(color: inputBorder, width: 1.5),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Remember me',
              style: GoogleFonts.poppins(fontSize: 13, color: labelText),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            'Forgot password?',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: primaryBlue,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // ── 9. SIGN IN BUTTON ─────────────────────────────────────────────────────
  Widget buildSignInButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'Sign in',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ── 10. DIVIDER WITH TEXT ─────────────────────────────────────────────────
  Widget buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Divider(color: hintText.withValues(alpha: 0.4), thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Sign in with',
            style: GoogleFonts.poppins(fontSize: 13, color: hintText),
          ),
        ),
        Expanded(
          child: Divider(color: hintText.withValues(alpha: 0.4), thickness: 1),
        ),
      ],
    );
  }

  // ── 11. SOCIAL ICON ───────────────────────────────────────────────────────
  Widget _buildSocialIcon({required String assetPath}) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Image.asset(assetPath, width: 40, height: 40),
        ),
      ),
    );
  }

  // ── 12. SOCIAL ICONS ROW ──────────────────────────────────────────────────
  Widget buildSocialRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialIcon(assetPath: 'assets/images/facebook.png'),
        const SizedBox(width: 20),
        _buildSocialIcon(assetPath: 'assets/images/twitter.png'),
        const SizedBox(width: 20),
        _buildSocialIcon(assetPath: 'assets/images/google.png'),
        const SizedBox(width: 20),
        _buildSocialIcon(assetPath: 'assets/images/apple-logo.png'),
      ],
    );
  }

  // ── 13. SIGN UP TEXT ──────────────────────────────────────────────────────
  Widget buildSignUpText() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: "Don't have an account? ",
          style: GoogleFonts.poppins(fontSize: 13, color: hintText),
          children: [
            TextSpan(
              text: 'Sign up',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── 14. WHITE BOTTOM CARD ─────────────────────────────────────────────────
  Widget buildBottomCard(double height) {
    return Positioned(
      top: height * 0.30,
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitle(),
              SizedBox(height: 28,),
              buildEmailField(),
              SizedBox(height: 18,),
              buildPasswordField(),
              SizedBox(height: 14,),
              buildRememberForgot(),
              SizedBox(height: 24,),
              buildSignInButton(),
              SizedBox(height: 30,),
              buildDivider(),
              SizedBox(height: 20,),
              buildSocialRow(),
              SizedBox(height: 28,),
              buildSignUpText()

            ],
          ),
        ),
      ),
    );
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          buildBg(size.height),
          buildBackButton(),
          buildBottomCard(size.height)

        ],
      ),
    );
  }
}