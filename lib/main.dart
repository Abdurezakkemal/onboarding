import 'package:flutter/material.dart';

void main() {
  runApp(const OnboardingApp());
}

class OnboardingApp extends StatelessWidget {
  const OnboardingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Onboarding',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xfff36b57)),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff46b59),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 2),
              SizedBox(
                height: 330,
                width: double.infinity,
                child: CustomPaint(painter: BoardArtistPainter()),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1e97f3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 44),
            ],
          ),
        ),
      ),
    );
  }
}

class BoardArtistPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final ink =
        Paint()
          ..color = Colors.black87
          ..strokeWidth = 2.2
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;
    final fillWhite =
        Paint()
          ..color = const Color(0xffffd7c3)
          ..style = PaintingStyle.fill;

    final board =
        Path()
          ..moveTo(size.width * .05, size.height * .17)
          ..lineTo(size.width * .48, size.height * .17)
          ..lineTo(size.width * .58, size.height * .69)
          ..lineTo(size.width * .13, size.height * .69)
          ..close();
    canvas.drawPath(board, fillWhite);
    canvas.drawPath(board, ink);

    canvas.drawLine(
      Offset(size.width * .21, size.height * .70),
      Offset(size.width * .06, size.height * .96),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .42, size.height * .70),
      Offset(size.width * .53, size.height * .96),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .32, size.height * .70),
      Offset(size.width * .32, size.height * .98),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .20, size.height * .96),
      Offset(size.width * .44, size.height * .96),
      ink,
    );

    final headCenter = Offset(size.width * .83, size.height * .20);
    canvas.drawCircle(headCenter, size.width * .12, fillWhite);
    canvas.drawCircle(headCenter, size.width * .12, ink);
    canvas.drawCircle(Offset(size.width * .78, size.height * .18), 2.2, ink);
    canvas.drawCircle(Offset(size.width * .84, size.height * .17), 2.2, ink);
    canvas.drawArc(
      Rect.fromCenter(center: headCenter, width: 42, height: 36),
      .35,
      1.2,
      false,
      ink,
    );

    canvas.drawLine(
      Offset(size.width * .79, size.height * .32),
      Offset(size.width * .72, size.height * .58),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .72, size.height * .58),
      Offset(size.width * .64, size.height * .94),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .72, size.height * .58),
      Offset(size.width * .89, size.height * .94),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .76, size.height * .39),
      Offset(size.width * .52, size.height * .47),
      ink,
    );
    canvas.drawLine(
      Offset(size.width * .71, size.height * .40),
      Offset(size.width * .52, size.height * .34),
      ink,
    );

    final hand =
        Path()
          ..moveTo(size.width * .46, size.height * .35)
          ..quadraticBezierTo(
            size.width * .40,
            size.height * .41,
            size.width * .35,
            size.height * .34,
          )
          ..quadraticBezierTo(
            size.width * .42,
            size.height * .48,
            size.width * .50,
            size.height * .40,
          );
    canvas.drawPath(hand, ink);
    canvas.drawLine(
      Offset(size.width * .48, size.height * .37),
      Offset(size.width * .60, size.height * .33),
      ink,
    );

    final palettePaint =
        Paint()
          ..color = const Color(0xffffba63)
          ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * .76, size.height * .68),
        width: size.width * .28,
        height: size.height * .09,
      ),
      palettePaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * .76, size.height * .68),
        width: size.width * .28,
        height: size.height * .09,
      ),
      ink,
    );
    for (final dot in [
      Offset(size.width * .67, size.height * .67),
      Offset(size.width * .75, size.height * .70),
      Offset(size.width * .85, size.height * .66),
    ]) {
      canvas.drawCircle(dot, 4.2, fillWhite);
      canvas.drawCircle(dot, 4.2, ink);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
