import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      vertical: ScreenUtil().setHeight(10),
      horizontal: ScreenUtil().setWidth(16),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
    );

    if (buttonType.toLowerCase() == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: fontColor,
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
        ),
        child: Text(buttonName),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        foregroundColor: fontColor,
        padding: padding,
        shape: shape,
      ),
      child: Text(buttonName),
    );
  }
}
