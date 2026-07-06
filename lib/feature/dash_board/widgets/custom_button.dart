import 'package:flutter/material.dart';

enum ButtonType { text, outline }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType? type;
  final Color? color;
  final Color? textColor;
  final double radius;
  final double? width;
  final double? height;
  final double? fontSize;
  final bool isCreateWidget;
  final Widget createWidget;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type,
    this.color,
    this.textColor,
    this.radius = 8,
    this.width,
    this.height,
    this.fontSize,
    this.isCreateWidget = false,
    this.createWidget = const SizedBox.shrink(),
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = color ?? Color(0xff4EB7F2);
    final txtColor = textColor;

    Widget childButton;

    switch (type) {
      case ButtonType.outline:
        childButton = OutlinedButton(
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: bgColor, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              color: txtColor ?? bgColor,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        break;

      case ButtonType.text:
        childButton = TextButton(
          onPressed: onPressed,
          style: ButtonStyle(
            // overlayColor: WidgetStateProperty.all(Colors.transparent),
            splashFactory: NoSplash.splashFactory,
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: txtColor ?? bgColor,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        break;

      default:
        childButton = ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          onPressed: onPressed,
          child: isCreateWidget
              ? createWidget
              : Text(
                  text,
                  style: TextStyle(
                    color: txtColor ?? Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        );
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 45,
      child: childButton,
    );
  }
}
