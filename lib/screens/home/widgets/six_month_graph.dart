import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// 6-Month Expense Graph Widget
/// 
/// Interactive graph - tapping selects a month
/// Shows monthly total expenses for last 6 months
class SixMonthGraph extends StatelessWidget {
  final List<double> expenses;
  final List<DateTime> months;
  final int selectedMonthIndex;
  final Function(int) onMonthSelected;

  const SixMonthGraph({
    super.key,
    required this.expenses,
    required this.months,
    required this.selectedMonthIndex,
    required this.onMonthSelected,
  });

  @override
  Widget build(BuildContext context) {
    final maxExpense = expenses.isNotEmpty 
        ? expenses.reduce((a, b) => a > b ? a : b) 
        : 1.0;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final graphWidth = constraints.maxWidth;
          final stepX = graphWidth / (expenses.length - 1);

          return Column(
            children: [
              // Graph
              SizedBox(
                height: 120,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapDown: (details) {
                    final box = context.findRenderObject() as RenderBox;
                    final local = box.globalToLocal(details.globalPosition);
                    final width = box.size.width;
                    
                    final stepX = width / (expenses.length - 1);
                    
                    // Find closest month using actual rendered width
                    int closestIndex = 0;
                    double minDistance = double.infinity;
                    
                    for (int i = 0; i < expenses.length; i++) {
                      final pointX = i * stepX;
                      final distance = (local.dx - pointX).abs();
                      if (distance < minDistance) {
                        minDistance = distance;
                        closestIndex = i;
                      }
                    }
                    
                    onMonthSelected(closestIndex);
                  },
                  child: CustomPaint(
                    painter: _GraphPainter(
                      expenses: expenses,
                      maxValue: maxExpense,
                      selectedIndex: selectedMonthIndex,
                      isDark: isDark,
                    ),
                    size: Size(graphWidth, 120),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Month Labels (Interactive) - Using same stepX positioning
              SizedBox(
                height: 32,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: List.generate(months.length, (index) {
                  final isSelected = index == selectedMonthIndex;
                  final labelX = index * stepX;
                  
                  return Positioned(
                    left: labelX,
                    child: Transform.translate(
                      offset: const Offset(-20, 0), // Approximate half-width centering
                      child: SizedBox(
                        width: 40,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => onMonthSelected(index),
                          child: Center(
                            child: Text(
                              DateFormat('MMM').format(months[index]),
                              style: TextStyle(
                                fontSize: 12,
                                color: isSelected 
                                    ? (isDark ? Colors.white : Colors.black)
                                    : (isDark ? Colors.grey[500] : Colors.grey[600]),
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GraphPainter extends CustomPainter {
  final List<double> expenses;
  final double maxValue;
  final int selectedIndex;
  final bool isDark;

  _GraphPainter({
    required this.expenses,
    required this.maxValue,
    required this.selectedIndex,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (expenses.isEmpty || expenses.length < 2) return;
    
    // Prevent NaN when all expenses are zero
    if (maxValue <= 0) return;

    final linePaint = Paint()
      ..color = isDark ? Colors.white : Colors.black
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    final stepX = size.width / (expenses.length - 1);
    final points = <Offset>[];

    // Collect all points
    for (int i = 0; i < expenses.length; i++) {
      final x = i * stepX;
      final y = size.height - (expenses[i] / maxValue * size.height * 0.8) - size.height * 0.1;
      
      // Validate point before adding
      if (!x.isNaN && !y.isNaN && x.isFinite && y.isFinite) {
        points.add(Offset(x, y));
      }
    }
    
    // Need at least 2 valid points to draw
    if (points.length < 2) return;

    // Draw smooth curve with Catmull-Rom style control points
    path.moveTo(points[0].dx, points[0].dy);
    
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      
      // Calculate tangent vectors for smooth transitions
      Offset tangent0, tangent1;
      
      if (i == 0) {
        // First point: use forward difference
        tangent0 = Offset(
          (points[1].dx - points[0].dx) * 0.5,
          (points[1].dy - points[0].dy) * 0.5,
        );
      } else {
        // Interior point: average of forward and backward differences
        tangent0 = Offset(
          (points[i + 1].dx - points[i - 1].dx) * 0.5,
          (points[i + 1].dy - points[i - 1].dy) * 0.5,
        );
      }
      
      if (i == points.length - 2) {
        // Last point: use backward difference
        tangent1 = Offset(
          (points[i + 1].dx - points[i].dx) * 0.5,
          (points[i + 1].dy - points[i].dy) * 0.5,
        );
      } else {
        // Interior point: average of forward and backward differences
        tangent1 = Offset(
          (points[i + 2].dx - points[i].dx) * 0.5,
          (points[i + 2].dy - points[i].dy) * 0.5,
        );
      }
      
      // Create control points using tangents
      final controlPoint1 = Offset(
        p0.dx + tangent0.dx * 0.33,
        p0.dy + tangent0.dy * 0.33,
      );
      final controlPoint2 = Offset(
        p1.dx - tangent1.dx * 0.33,
        p1.dy - tangent1.dy * 0.33,
      );
      
      path.cubicTo(
        controlPoint1.dx, controlPoint1.dy,
        controlPoint2.dx, controlPoint2.dy,
        p1.dx, p1.dy,
      );
    }

    canvas.drawPath(path, linePaint);

    // Draw dotted vertical line for selected month
    if (selectedIndex >= 0 && selectedIndex < points.length) {
      final selectedPoint = points[selectedIndex];
      
      final dottedPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.3)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      // Draw dotted line from point to bottom
      final dashHeight = 5.0;
      final dashSpace = 3.0;
      double startY = selectedPoint.dy;
      
      while (startY < size.height) {
        canvas.drawLine(
          Offset(selectedPoint.dx, startY),
          Offset(selectedPoint.dx, startY + dashHeight),
          dottedPaint,
        );
        startY += dashHeight + dashSpace;
      }

      // Draw selection circle marker
      final circlePaint = Paint()
        ..color = isDark ? Colors.white : Colors.black
        ..style = PaintingStyle.fill;
      canvas.drawCircle(selectedPoint, 5, circlePaint);
      
      // Center color
      final centerPaint = Paint()
        ..color = isDark ? Colors.black : Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(selectedPoint, 3, centerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
