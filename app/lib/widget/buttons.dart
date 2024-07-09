import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';

class CustomFillButton extends StatelessWidget {
  const CustomFillButton({
    super.key,
    required this.title,
    this.width = double.infinity,
    this.height = 50,
    this.color,
    this.onPressed,
  });

  final String title;
  final double width;
  final double height;
  final Color? color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(56),
          ),
        ),
        child: Text(
          title,
          style: whiteTextStyle.copyWith(
            fontSize: 16,
            fontWeight: semiBold,
          ),
        ),
      ),
    );
  }
}

class CustomFillButtonMenu extends StatelessWidget {
  const CustomFillButtonMenu({
    super.key,
    required this.title,
    this.height = 50,
    this.onPressed,
    this.bgcolor,
    this.textcolor,
  });

  final String title;
  final double height;
  final VoidCallback? onPressed;
  final Color? bgcolor;
  final Color? textcolor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: bgcolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(56),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            title,
            style: whiteTextStyle.copyWith(
              fontSize: 14,
              fontWeight: semiBold,
              color: textcolor,
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.title,
    this.width = double.infinity,
    this.height = 24,
    this.onPressed,
  });

  final String title;
  final double width;
  final double height;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
        ),
        child: Text(
          title,
          style: whiteTextStyle.copyWith(fontSize: 16, color: greyColor),
        ),
      ),
    );
  }
}
