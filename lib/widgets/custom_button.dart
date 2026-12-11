import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
    this.backgroundColor,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final type = buttonType.toLowerCase();
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(24),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
    );

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
          backgroundColor: backgroundColor,
        ),
        child: CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(13),
          color: fontColor,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    if (type == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: padding,
          shape: shape,
        ),
        child: CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(13),
          color: fontColor,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor,
      ),
      child: CustomText(
        text: buttonName,
        fontSize: ScreenUtil().setSp(13),
        color: fontColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}