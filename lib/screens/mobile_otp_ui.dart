import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OTPScreen extends StatefulWidget {

  const OTPScreen({
    super.key,

  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController otpController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String currentOTP = "";
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    // otpController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void onSubmitPressed() {
    if (currentOTP.length != 4) {
      setState(() {
        hasError = true;
      });
      _showErrorSnackBar('Please enter complete OTP');
      return;
    }

    // Add your OTP verification logic here
    _showSuccessSnackBar('OTP verified successfully!');

    // Navigate to next screen
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
  }

  void onResendOTP() {
    // Add your resend OTP logic here
    _showSuccessSnackBar('OTP has been resent to your mobile number');

    // Clear the input
    setState(() {
      currentOTP = "";
      hasError = false;
    });
    otpController.clear();
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              message,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFFEF4444),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Custom Widget Methods
  Widget buildLogo() {
    return Center(
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFBBF24).withValues(alpha: .8),
              Color(0xFFFBBF24).withValues(alpha: .8),
            ],
          ),
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.3),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.asset(
            "assets/images/password.png",
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      'OTP',
      style: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF1F2937),
        letterSpacing: -0.5,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'Please enter the OTP sent to your mobile number',
      textAlign: TextAlign.center,
      style: GoogleFonts.inter(
        fontSize: 15,
        color: const Color(0xFF6B7280),
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
    );
  }

  Widget buildHeader() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildLogo(),
            const SizedBox(height: 32),
            _buildTitle(),
            const SizedBox(height: 12),
            _buildSubtitle(),
          ],
        ),
      ),
    );
  }

  Widget buildOTPInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: PinCodeTextField(
        appContext: context,
        length: 4,
        controller: otpController,
        obscureText: false,
        animationType: AnimationType.fade,
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(14),
          fieldHeight: 60,
          fieldWidth: 60,
          activeFillColor: const Color(0xFFF8F9FA),
          selectedFillColor: const Color(0xFFF8F9FA),
          inactiveFillColor: const Color(0xFFF8F9FA),
          activeColor: const Color(0xFFFBBF24),
          selectedColor: const Color(0xFFFBBF24),
          inactiveColor: const Color(0xFFE5E7EB),
          errorBorderColor: const Color(0xFFEF4444),
        ),
        cursorColor: const Color(0xFF1F2937),
        animationDuration: const Duration(milliseconds: 300),
        enableActiveFill: true,
        keyboardType: TextInputType.number,
        textStyle: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF1F2937),
        ),
        onCompleted: (value) {
        },
        onChanged: (value) {
          setState(() {
            currentOTP = value;
            hasError = false;
          });
        },
        beforeTextPaste: (text) {
          return true;
        },
      ),
    );
  }

  Widget buildResendSection() {
    return Column(
      children: [
        Text(
          'Didn\'t receive an OTP ?',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: const Color(0xFF6B7280),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: onResendOTP,
          child: Text(
            'Resend OTP',
            style: GoogleFonts.inter(
              fontSize: 16,
              color: const Color(0xFF1F2937),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onSubmitPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              'Submit',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildFormSection() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(100)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 24,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 60,),
            buildOTPInput(),
            SizedBox(height: 60,),
            buildResendSection(),
            Spacer(),
            buildSubmitButton(),
            SizedBox(height: 16,)

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD370),
      body: Column(
        children: [

          Expanded(
              flex: 2,
              child: buildHeader()),
          Expanded(
              flex: 3,
              child: buildFormSection()),


        ],
      ),
    );
  }
}