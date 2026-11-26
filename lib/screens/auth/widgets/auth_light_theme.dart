import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared light-mode design tokens and components for Auth & Entry screens.
class AuthLightTokens {
  static const Color bgColor = Color(0xFFECF1FE);
  static const Color limeGreen = Color(0xFFB5E076);
  static const Color accentBlue = Color(0xFF434AEF);
  static const Color darkText = Color(0xFF181C21);
  static const Color titleText = Color(0xFF0D1014);
  static const Color bodyText = Color(0xFF363C44);
  static const Color mutedText = Color(0xFF505862);
  static const Color linkGreen = Color(0xFF3C581C);
  static const Color borderColor = Color(0xFFD9DFEE);
}

class AuthLightBackground extends StatelessWidget {
  const AuthLightBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _AuthLightBackgroundPainter(),
    );
  }
}

class _AuthLightBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final topBlob = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFD2DBFE).withValues(alpha: 0.9),
          const Color(0xFFECF1FE).withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.12, size.height * 0.1),
          radius: size.width * 0.65,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.1),
      size.width * 0.65,
      topBlob,
    );

    final midBlob = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFDCE2FF).withValues(alpha: 0.8),
          const Color(0xFFECF1FE).withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.85, size.height * 0.44),
          radius: size.width * 0.58,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.44),
      size.width * 0.58,
      midBlob,
    );

    final wave = Path()
      ..moveTo(0, size.height * 0.68)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.61,
        size.width,
        size.height * 0.68,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      wave,
      Paint()..color = Colors.white.withValues(alpha: 0.52),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AuthBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const AuthBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        icon: const Icon(
          Icons.chevron_left_rounded,
          color: AuthLightTokens.titleText,
          size: 30,
        ),
        onPressed: onTap ?? () => Navigator.of(context).maybePop(),
      ),
    );
  }
}

class AuthPillTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const AuthPillTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<AuthPillTextField> createState() => _AuthPillTextFieldState();
}

class _AuthPillTextFieldState extends State<AuthPillTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: GoogleFonts.urbanist(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: AuthLightTokens.darkText,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: _obscure,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          style: GoogleFonts.urbanist(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AuthLightTokens.darkText,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: GoogleFonts.urbanist(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: AuthLightTokens.mutedText,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 15,
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AuthLightTokens.mutedText,
                      size: 20,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  )
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(
                color: AuthLightTokens.borderColor,
                width: 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(
                color: AuthLightTokens.accentBlue,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(999),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class AuthPrimaryLimeButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  const AuthPrimaryLimeButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AuthLightTokens.limeGreen,
          foregroundColor: AuthLightTokens.titleText,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: AuthLightTokens.titleText,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leadingIcon != null) ...[
                    Icon(leadingIcon, size: 20, color: AuthLightTokens.titleText),
                    const SizedBox(width: 10),
                  ],
                  Text(
                    text,
                    style: GoogleFonts.urbanist(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AuthLightTokens.titleText,
                    ),
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: 10),
                    Icon(
                      trailingIcon,
                      size: 20,
                      color: AuthLightTokens.titleText,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class AuthSocialButton extends StatelessWidget {
  final String label;
  final bool isApple;
  final VoidCallback onPressed;

  const AuthSocialButton({
    super.key,
    required this.label,
    required this.isApple,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AuthLightTokens.titleText,
          side: const BorderSide(color: AuthLightTokens.borderColor, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isApple)
              const Icon(Icons.apple, size: 22, color: Colors.black)
            else
              Text(
                'G',
                style: GoogleFonts.instrumentSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.urbanist(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AuthLightTokens.titleText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
