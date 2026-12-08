import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Geometry and shared pieces for the auth screens. Both screens use these so
/// they stay identical, and every size goes through ScreenUtil against the
/// 430x932 design.
class AuthLayout {
  AuthLayout._();

  static double get cardRadius => 18.r;
  static double get cardPaddingHorizontal => 24.w;
  static double get cardPaddingVertical => 28.h;
}

/// The small label above the card ("sign in" / "sign up").
class AuthTopLabel extends StatelessWidget {
  const AuthTopLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 6.w, bottom: 10.h),
      child: Text(
        text,
        style: AppStyles.regular12Text.copyWith(
          color: AppColors.whiteColor.withValues(alpha: 0.6),
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

/// White shopping bag with a small green arrow rising out of it.
class AuthStoreBagIcon extends StatelessWidget {
  const AuthStoreBagIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70.w,
      height: 64.h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          Icon(
            Icons.shopping_bag_outlined,
            color: AppColors.whiteColor,
            size: 58.r,
          ),
          Positioned(
            right: -2.w,
            top: -6.h,
            child: Transform.rotate(
              angle: -0.35,
              child: Icon(
                Icons.arrow_upward_rounded,
                color: AppColors.greenColor,
                size: 22.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Filled version of the bag, used on the signup screen: a body a shade darker
/// than the card, a white stroke, green stripes across the lower part and the
/// same green arrow coming out of the top right.
class AuthFilledStoreBagIcon extends StatelessWidget {
  const AuthFilledStoreBagIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70.w,
      height: 64.h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          const Positioned.fill(child: CustomPaint(painter: _FilledBagPainter())),
          Positioned(
            right: -2.w,
            top: -6.h,
            child: Transform.rotate(
              angle: -0.35,
              child: Icon(
                Icons.arrow_upward_rounded,
                color: AppColors.greenColor,
                size: 22.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilledBagPainter extends CustomPainter {
  const _FilledBagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.13, h * 0.29, w * 0.74, h * 0.70),
      Radius.circular(w * 0.13),
    );

    canvas.drawRRect(
      body,
      Paint()
        ..color = AppColors.primaryDark
        ..style = PaintingStyle.fill,
    );

    final Paint stroke = Paint()
      ..color = AppColors.whiteColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeJoin = StrokeJoin.round;
    canvas.drawRRect(body, stroke);

    final Path handle = Path()
      ..moveTo(w * 0.33, h * 0.30)
      ..cubicTo(w * 0.33, h * 0.04, w * 0.67, h * 0.04, w * 0.67, h * 0.30);
    canvas.drawPath(
      handle,
      Paint()
        ..color = AppColors.whiteColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round,
    );

    final Paint stripe = Paint()
      ..color = AppColors.greenColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 4; i++) {
      final double x = w * (0.29 + i * 0.145);
      canvas.drawLine(Offset(x, h * 0.54), Offset(x, h * 0.82), stripe);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Bold white label above a field.
class AuthFieldLabel extends StatelessWidget {
  const AuthFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppStyles.regular14Text.copyWith(
        color: AppColors.whiteColor,
        fontSize: 13.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
