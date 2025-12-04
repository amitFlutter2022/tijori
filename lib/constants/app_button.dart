import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
    final Widget? image;
  final VoidCallback onPressed;
  final TextStyle? textStyle;
  final bool isGradient;
  final Color? backgroundColor;
  final Color? overlayColor;
  final double height;
  final double? borderRadius;
  final BorderRadiusGeometry? customBorderRadius;
  final EdgeInsetsGeometry? padding;
  final double elevation;
     final Widget? child;

  const AppButton({
    Key? key,
      this.image,
    required this.text,
    required this.onPressed,
    this.textStyle,
    this.isGradient = false,
    this.backgroundColor,
    this.overlayColor,
    this.height = 52,
    this.child,
    this.borderRadius,
    this.customBorderRadius,
    this.padding,
    this.elevation = 0,
  }) : super(key: key);

  // Factory constructor for gradient button
  factory AppButton.gradient({
    required String text,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    double height = 52,
    double? borderRadius,
    Widget? child,
    BorderRadiusGeometry? customBorderRadius,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      textStyle: textStyle ?? const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      isGradient: true,
      height: height,
      borderRadius: borderRadius ?? 12,
      customBorderRadius: customBorderRadius,
      child: child,
    );
  }

  // Factory constructor for solid color button
  factory AppButton.solid({
    required String text,
    required VoidCallback onPressed,
    TextStyle? textStyle,
    Widget? image,
    Color? backgroundColor,
    Color? overlayColor,
    double height = 52,
    double? borderRadius,
    BorderRadiusGeometry? customBorderRadius,
    double elevation = 0,
  }) {
    return AppButton(
      text: text,
      image: image,
      onPressed: onPressed,
      textStyle: textStyle,
      backgroundColor: backgroundColor ?? Colors.white.withOpacity(0.5),
      overlayColor: overlayColor,
      height: height,
      borderRadius: borderRadius ?? 8,
      customBorderRadius: customBorderRadius,
      elevation: elevation,
      isGradient: false,
    );
  }

  BorderRadiusGeometry get _borderRadius {
    if (customBorderRadius != null) {
      return customBorderRadius!;
    }
    return BorderRadius.circular(borderRadius ?? (isGradient ? 12 : 8));
  }

  @override
  Widget build(BuildContext context) {
    if (isGradient) {
      // Gradient button
      return Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: _borderRadius,
          gradient: const LinearGradient(
            colors: [
              Color(0xFF31C4EB), // Light teal/cyan
              Color(0xFF0D9D99), // Darker teal/green
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: _borderRadius,
            ),
            padding: padding ?? const EdgeInsets.symmetric(vertical: 13),
          ),
          child:child?? Text(
            text,
            style: textStyle ?? const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    } else {
      // Solid color button
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.white.withOpacity(0.5),
          minimumSize: Size(double.infinity, height),
          overlayColor: overlayColor,
          elevation: elevation,
          shape: RoundedRectangleBorder(
            borderRadius: _borderRadius,
          ),
          padding: padding ?? const EdgeInsets.symmetric(vertical: 13),
        ),
        child: image!=null?Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [Expanded(
              flex: 3,

              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                            text,
                            style: textStyle ?? const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                            ),
                          ),
              )), Expanded(
            flex: 2,
              child: Align(
                  alignment: AlignmentDirectional.center,

                  child: image!))],):Text(
          text,
          style: textStyle ?? const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      );
    }
  }
}