import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    required this.studentName,
    required this.totalMarks,
    required this.grade,
    required this.percentage,
    required this.totalPossibleMarks,
    required this.academicYear,
    super.key,
  });

  final String studentName;
  final int totalMarks;
  final double percentage;
  final String grade;
  final int totalPossibleMarks;
  final String academicYear;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text('Student Results'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Student Information Card
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  // Purple Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Colors.deepPurple,
                          Colors.purple,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.school,
                          color: Colors.white,
                          size: 40,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Student Information',
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Student Details
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundImage: AssetImage(
                            'lib/assets/images/student.png',
                          ),
                          radius: 40,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                studentName,
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepPurple,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month,
                                    color: Colors.deepPurple,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      academicYear,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Results Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Total Marks
                    Row(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 45,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Total Marks',
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '$totalMarks',
                            textAlign: TextAlign.right,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    const Divider(),
                    const SizedBox(height: 8),

                    // Percentage
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.lightBlue,
                          child: Icon(
                            Icons.percent,
                            color: Color.fromARGB(
                              255,
                              23,
                              98,
                              159,
                            ),
                            size: 45,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Percentage',
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${percentage.toStringAsFixed(2)}%',
                            textAlign: TextAlign.right,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    const Divider(),
                    const SizedBox(height: 8),

                    // Grade
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Color.fromARGB(
                            255,
                            227,
                            144,
                            242,
                          ),
                          child: Icon(
                            Icons.workspace_premium,
                            color: Colors.deepPurple,
                            size: 45,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Grade',
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            grade,
                            textAlign: TextAlign.right,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    const Divider(),
                    const SizedBox(height: 8),

                    // Total Possible Marks
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.lightGreen,
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 45,
                          ),
                        ),
                        const SizedBox(width: 12),

                        Text(
                          'Total Possible Marks',
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        Expanded(
                          child: Text(
                            totalPossibleMarks.toString(),
                            textAlign: TextAlign.right,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // OUR BANNER DESIGN WILL GO HERE

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Bottom decorative purple waves
                    Positioned.fill(
                      child: CustomPaint(
                        painter: BottomWavesPainter(),
                      ),
                    ),

                    // Main banner content
                    Row(
                      children: [
                        // Golden trophy section
                        Container(
                          width: 110,
                          height: 150,
                          alignment: Alignment.center,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Trophy
                              Icon(
                                Icons.emoji_events,
                                color: Colors.amber.shade700,
                                size: 85,
                                shadows: [
                                  Shadow(
                                    color: Colors.amber.withOpacity(0.4),
                                    blurRadius: 12,
                                    offset: const Offset(2, 4),
                                  ),
                                ],
                              ),

                              // Left golden leaves
                              Positioned(
                                left: 0,
                                top: 35,
                                child: Transform.rotate(
                                  angle: -0.6,
                                  child: Icon(
                                    Icons.eco,
                                    color: Colors.amber.shade700,
                                    size: 28,
                                  ),
                                ),
                              ),

                              // Right golden leaves
                              Positioned(
                                right: 0,
                                top: 35,
                                child: Transform.rotate(
                                  angle: 0.6,
                                  child: Icon(
                                    Icons.eco,
                                    color: Colors.amber.shade700,
                                    size: 28,
                                  ),
                                ),
                              ),

                              // Small golden star
                              Positioned(
                                top: 5,
                                right: 12,
                                child: Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Ribbon and text section
                        Expanded(
                          child: SizedBox(
                            height: 125,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Decorative ribbon
                                Positioned.fill(
                                  child: CustomPaint(
                                    painter: RibbonPainter(),
                                  ),
                                ),

                                // Ribbon text
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 16,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Excellent\nPerformance!',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          height: 1.3,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        'Keep up the great work!',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Decorative stars around the banner
                    Positioned(
                      top: 5,
                      left: 115,
                      child: Icon(
                        Icons.auto_awesome,
                        color: Colors.amber,
                        size: 22,
                      ),
                    ),

                    Positioned(
                      top: 5,
                      right: 5,
                      child: Icon(
                        Icons.star,
                        color: Colors.deepPurple,
                        size: 18,
                      ),
                    ),

                    Positioned(
                      bottom: 30,
                      right: 8,
                      child: Icon(
                        Icons.auto_awesome,
                        color: Colors.amber.shade700,
                        size: 23,
                      ),
                    ),

                    Positioned(
                      bottom: 28,
                      left: 120,
                      child: Icon(
                        Icons.star,
                        color: Colors.deepPurple.shade300,
                        size: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height * 0.18)
      ..lineTo(size.width * 0.88, size.height * 0.18)
      ..lineTo(size.width, size.height * 0.5)
      ..lineTo(size.width * 0.88, size.height * 0.82)
      ..lineTo(0, size.height * 0.82)
      ..lineTo(size.width * 0.10, size.height * 0.5)
      ..close();

    final shadowPaint = Paint()..color = Colors.deepPurple.withOpacity(0.25);

    canvas.drawShadow(
      path,
      Colors.deepPurple.withOpacity(0.3),
      7,
      true,
    );

    final paint = Paint()
      ..shader =
          const LinearGradient(
            colors: [
              Color(0xFF51218B),
              Color(0xFF8050C5),
              Color(0xFF51218B),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(
            Rect.fromLTWH(0, 0, size.width, size.height),
          );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class BottomWavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final firstWave = Path()
      ..moveTo(0, size.height - 45)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height - 75,
        size.width * 0.65,
        size.height - 40,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height - 15,
        size.width,
        size.height - 45,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final firstPaint = Paint()
      ..color = Colors.deepPurple.shade300.withOpacity(0.7);

    canvas.drawPath(firstWave, firstPaint);

    final secondWave = Path()
      ..moveTo(0, size.height - 20)
      ..quadraticBezierTo(
        size.width * 0.4,
        size.height - 55,
        size.width * 0.7,
        size.height - 20,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height,
        size.width,
        size.height - 15,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final secondPaint = Paint()
      ..color = Colors.deepPurple.shade700.withOpacity(0.85);

    canvas.drawPath(secondWave, secondPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
