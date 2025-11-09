import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedRoleText extends StatelessWidget {
  final List<String> roles;
  final TextStyle? textStyle;

  const AnimatedRoleText({
    super.key,
    required this.roles,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedTextKit(
      animatedTexts: roles.map((role) {
        return TypewriterAnimatedText(
          role,
          textStyle: textStyle ??
              GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
          speed: const Duration(milliseconds: 100),
        );
      }).toList(),
      repeatForever: true,
      pause: const Duration(milliseconds: 2000),
      displayFullTextOnTap: true,
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final TextStyle? style;

  const GradientText({
    super.key,
    required this.text,
    required this.gradient,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style?.copyWith(color: Colors.white) ??
            const TextStyle(color: Colors.white),
      ),
    );
  }
}
