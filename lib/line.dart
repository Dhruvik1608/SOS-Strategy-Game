import 'dart:ui';

import 'package:flutter/material.dart';

class SOSPainter extends CustomPainter {
  final List<List<int>> sosPairs;

  SOSPainter({required this.sosPairs});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    for (var pair in sosPairs) {
      final p1 = _indexToOffset(pair[0], size);
      final p2 = _indexToOffset(pair[2], size);
      canvas.drawLine(p1, p2, paint);
    }
  }

  Offset _indexToOffset(int index, Size size) {
    final row = index ~/ 6;
    final col = index % 6;
    final cellWidth = size.width / 6;
    final cellHeight = size.height / 7;
    return Offset(
        col * cellWidth + cellWidth / 2, row * cellHeight + cellHeight / 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
