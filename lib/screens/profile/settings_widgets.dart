import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/responsive_mobile_frame.dart';

/// Shared Figma design tokens & scaffold for Settings sub-screens (`#F7F8F9`).
class SettingsTokens {
  static const Color bgColor = Color(0xFFF7F8F9);
  static const Color titleColor = Color(0xFF1C1C1A);
  static const Color darkText = Color(0xFF0D1014);
  static const Color bodyText = Color(0xFF363C44);
  static const Color greenAccent = Color(0xFF3C581C);
  static const Color limeGreen = Color(0xFFB5E076);
  static const Color toggleGreen = Color(0xFF7AB52D);
  static const Color chipBg = Color(0xFFECEEF1);
  static const Color destructiveRed = Color(0xFFC8082F);
}

class SettingsPageScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final Widget? bottomBar;

  const SettingsPageScaffold({
    super.key,
    required this.title,
    required this.body,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    final topInset = (MediaQuery.paddingOf(context).top - 14).clamp(8.0, 34.0);
    return Scaffold(
      backgroundColor: SettingsTokens.bgColor,
      body: SafeArea(
        top: false,
        child: ResponsiveMobileFrame(
          backgroundColor: SettingsTokens.bgColor,
          child: Column(
            children: [
              // Header: < Back | Title
              Padding(
                padding: EdgeInsets.fromLTRB(8, topInset, 8, 4),
                child: SizedBox(
                  height: 48,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.chevron_left_rounded,
                          size: 28,
                          color: SettingsTokens.titleColor,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.urbanist(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.titleColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
              Expanded(child: body),
              if (bottomBar != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                  color: Colors.white,
                  child: bottomBar,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsLimeButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  const SettingsLimeButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: SettingsTokens.limeGreen,
          foregroundColor: SettingsTokens.darkText,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18, color: SettingsTokens.darkText),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: GoogleFonts.urbanist(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: SettingsTokens.darkText,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, size: 20, color: SettingsTokens.darkText),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsLabeledField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final Widget? trailingLabel;
  final bool readOnly;
  final Widget? suffix;

  const SettingsLabeledField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.trailingLabel,
    this.readOnly = false,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.urbanist(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: SettingsTokens.bodyText,
                ),
              ),
            ),
            ?trailingLabel,
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          readOnly: readOnly,
          style: GoogleFonts.urbanist(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: SettingsTokens.darkText,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.urbanist(
              fontSize: 14.5,
              color: const Color(0xFF707985),
            ),
            suffixIcon: suffix != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: suffix,
                  )
                : null,
            suffixIconConstraints: const BoxConstraints(minHeight: 0, minWidth: 0),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 13,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: const BorderSide(color: Color(0xFFE5E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: const BorderSide(
                color: Color(0xFF434AEF),
                width: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
