import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialIconButton extends StatefulWidget {
  const SocialIconButton({
    super.key,
    required this.image,
    required this.title,
    required this.onTap,
    this.color,
    this.textColor,
    this.iconColor,
    this.height = 50,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  final String image;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final Color? textColor;
  final Color? iconColor;
  final double height;
  final BorderRadius borderRadius;

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.color ?? Colors.white;
    final textColorFinal = widget.textColor ?? Colors.black87;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Material(
            color: backgroundColor,
            borderRadius: widget.borderRadius,
            elevation: 1, // قللتها شوية عشان تبقى Clean أكتر
            shadowColor: Colors.black.withValues(
              alpha: 0.05,
            ), // تعديل بسيط لضمان التوافق
            child: Container(
              height: widget.height,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: widget.borderRadius,
                border: Border.all(
                  color: Colors.grey.withValues(alpha: 0.2), // حدود خفيفة جداً
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // هنا بنستخدم الـ SVG اللي هيخلي الصورة جودتها عالية
                  SvgPicture.asset(
                    widget.image,
                    height: 22,
                    width: 22,
                    // التعديل ده عشان لو حابب تلون الأيقونة (زي أبل مثلاً)
                    colorFilter: widget.iconColor != null
                        ? ColorFilter.mode(widget.iconColor!, BlendMode.srcIn)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.title,
                    style: TextStyle(
                      color: textColorFinal,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
