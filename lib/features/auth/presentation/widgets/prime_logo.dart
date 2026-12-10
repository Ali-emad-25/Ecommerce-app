import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/app_colors.dart';

/// PRIME logo: a drawn "P" mark + wordmark. Replace the CustomPaint with
/// `Image.asset(...)` if you get the real logo file.
class PrimeLogo extends StatelessWidget {
  const PrimeLogo({super.key, this.height = 30});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: height * 0.875,
          height: height,
          child: CustomPaint(painter: _PrimeMarkPainter()),
        ),
        const SizedBox(width: 6),
        Text(
          'PRIME',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: AppColors.authTextDark,
          ),
        ),
      ],
    );
  }
}

class _PrimeMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // drawn on a 28 x 32 grid, then scaled to fit
    canvas.scale(size.width / 28, size.height / 32);

    final navy = Paint()..color = AppColors.logoNavy;
    final blue = Paint()..color = AppColors.brandBlue;

    // stem
    canvas.drawPath(
      Path()
        ..moveTo(2, 2)
        ..lineTo(10, 2)
        ..lineTo(10, 21)
        ..lineTo(2, 30)
        ..close(),
      navy,
    );

    // bowl
    canvas.drawPath(
      Path()
        ..moveTo(10, 2)
        ..lineTo(18, 2)
        ..quadraticBezierTo(27, 2, 27, 10)
        ..quadraticBezierTo(27, 18, 18, 18)
        ..lineTo(10, 18)
        ..close(),
      blue,
    );

    // small tail
    canvas.drawPath(
      Path()
        ..moveTo(10, 22)
        ..lineTo(19, 22)
        ..lineTo(10, 31)
        ..close(),
      blue,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}