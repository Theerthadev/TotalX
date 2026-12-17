import 'package:flutter/material.dart';
import 'package:flutter_example/screens/homescreen.dart';
import 'package:flutter_example/services/splash_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _handleGoogleSignIn(BuildContext context) async {
    final loginService = context.read<LoginService>();
    final user = await loginService.signInWithGoogle();
    if (!context.mounted) return;

    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Homescreen()),
      );
    } else if (loginService.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(loginService.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<LoginService>().isLoading;
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 72, left: 16),
              child: SizedBox(
                height: 22,
                width: 251,
                child: Text(
                  'Login or create an Account',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff333333),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.0,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 84),
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Welcome\n',
                        style: GoogleFonts.montserrat(
                          fontSize: 26,
                          color: const Color(0xff05609A),
                          fontWeight: FontWeight.w600,
                          height: 1.0,
                          letterSpacing: 0,
                        ),
                      ),
                      TextSpan(
                        text: 'TOTAL-X',
                        style: GoogleFonts.montserrat(
                          fontSize: 29,
                          color: const Color(0xff05609A),
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 47),
              child: Center(
                child: SizedBox(
                  height: 234.4,
                  width: 298,
                  child: Image.asset(
                    "assets/images/asset1.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 63, left: 16, right: 16),
              child: GestureDetector(
                onTap: isLoading ? null : () => _handleGoogleSignIn(context),
                child: Container(
                  width: double.infinity,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.4),
                    ),
                  ),
                  child: isLoading
                      ? const Center(
                          child: SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/icon1.png',
                              width: 24,
                              height: 24,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Continue With Google',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                height: 1,
                                letterSpacing: 0,
                                color: const Color(0xff000000),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 16,
                left: 16,
                right: 16,
                bottom: 24,
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'By Continuing, I agree to TotalX’',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                        height: 1.2,
                        color: const Color(0xff000000),
                      ),
                    ),
                    TextSpan(
                      text: ' Terms and condition ',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff2873F0),
                        letterSpacing: 0,
                        height: 1.2,
                      ),
                    ),
                    TextSpan(
                      text: '& ',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff000000),
                        letterSpacing: 0,
                        height: 1.2,
                      ),
                    ),
                    TextSpan(
                      text: 'privacy policy',
                      style: GoogleFonts.montserrat(
                        height: 1.2,
                        letterSpacing: 0,
                        fontSize: 11,
                        color: const Color(0xff2873F0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
