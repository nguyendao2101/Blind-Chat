import 'package:flutter/material.dart';

class CommonText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final String? fontFamily;
  final double? letterSpacing;
  final double? height;

  const CommonText(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.fontFamily,
    this.letterSpacing,
    this.height,
  });

  // Heading 1
  factory CommonText.h1(
    String text, {
    Key? key,
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    FontWeight? fontWeight,
  }) {
    return CommonText(
      text,
      key: key,
      fontSize: 24,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }

  // Heading 2
  factory CommonText.h2(
    String text, {
    Key? key,
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    FontWeight? fontWeight,
  }) {
    return CommonText(
      text,
      key: key,
      fontSize: 20,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }

  // Heading 3
  factory CommonText.h3(
    String text, {
    Key? key,
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    FontWeight? fontWeight,
  }) {
    return CommonText(
      text,
      key: key,
      fontSize: 18,
      fontWeight: fontWeight ?? FontWeight.w600,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }

  // Body
  factory CommonText.body(
    String text, {
    Key? key,
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    FontWeight? fontWeight,
  }) {
    return CommonText(
      text,
      key: key,
      fontSize: 14,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }

  // Caption
  factory CommonText.caption(
    String text, {
    Key? key,
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
  }) {
    return CommonText(
      text,
      key: key,
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: color ?? Colors.grey,
      textAlign: textAlign,
      maxLines: maxLines,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? (overflow ?? TextOverflow.ellipsis) : overflow,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        decoration: decoration,
        fontFamily: fontFamily,
        letterSpacing: letterSpacing,
        height: height,
      ),
    );
  }
}
