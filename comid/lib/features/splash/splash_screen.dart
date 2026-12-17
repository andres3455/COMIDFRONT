import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_drawing/path_drawing.dart';

import '../../core/supabase_client.dart';

import 'logo_paths.dart';

/// Velocidad de la animación: 1.0 = normal, 1.5 = más rápida, etc.
const double _speed = 1.0;
bool splashCompleted = false;

/// Segundos que se queda el logo completo antes de pasar al login.
const double _holdSeconds = 0.8;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static final double _drawSeconds = _parts.fold<double>(
    0,
    (sum, p) => sum + p.duration,
  );
  static final double _totalSeconds = _drawSeconds + _holdSeconds;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (_totalSeconds / _speed * 1000).round()),
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        splashCompleted = true;
        final hasSession = supabase.auth.currentSession != null;
        context.go(hasSession ? '/feed' : '/login');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const ui.Color.fromARGB(255, 255, 0, 0),
      body: Center(
        child: FractionallySizedBox(
          widthFactor: 0.94,
          child: AspectRatio(
            aspectRatio: _viewW / _viewH,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => CustomPaint(
                painter: _LogoPainter(
                  time: _controller.value * _totalSeconds,
                  drawSeconds: _drawSeconds,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Geometría y partes del logo ─────────────────────────────────────

const double _viewX = -50;
const double _viewY = -440;
const double _viewW = 1060;
const double _viewH = 760;

const double _fillSeconds = 0.25; // fade del relleno de cada letra

class _Part {
  _Part({
    required String data,
    required this.duration,
    this.filled = false,
    this.evenOdd = false,
    this.strokeWidth = 2,
  }) : path = parseSvgPathData(data) {
    if (evenOdd) path.fillType = ui.PathFillType.evenOdd;
    length = path.computeMetrics().fold<double>(0, (sum, m) => sum + m.length);
  }

  final Path path;
  final double duration;
  final bool filled;
  final bool evenOdd;
  final double strokeWidth;
  late final double length;
}

// Orden de dibujo: C, o, m, i, d, sombrero, tenedor
final List<_Part> _parts = [
  _Part(data: LogoPaths.c, duration: 0.55, filled: true),
  _Part(data: LogoPaths.o, duration: 0.60, filled: true, evenOdd: true),
  _Part(data: LogoPaths.m, duration: 0.70, filled: true),
  _Part(data: LogoPaths.i, duration: 0.65, filled: true),
  _Part(data: LogoPaths.d, duration: 0.55, filled: true, evenOdd: true),
  _Part(data: LogoPaths.hat, duration: 0.95, strokeWidth: 24),
  _Part(data: LogoPaths.teeth, duration: 0.70, strokeWidth: 22),
];

double _easeInOutCubic(double x) =>
    x < 0.5 ? 4 * x * x * x : 1 - math.pow(-2 * x + 2, 3) / 2;

// ── Painter ─────────────────────────────────────────────────────────

class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.time, required this.drawSeconds});

  final double time; // segundos de animación transcurridos
  final double drawSeconds;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / _viewW, size.height / _viewH);
    canvas.translate(
      (size.width - _viewW * scale) / 2,
      (size.height - _viewH * scale) / 2,
    );
    canvas.scale(scale);
    canvas.translate(-_viewX, -_viewY);

    final strokePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillPaint = Paint()..style = PaintingStyle.fill;

    Offset? penPos;
    double accumulated = 0;

    for (final part in _parts) {
      final start = accumulated;
      final end = start + part.duration;
      accumulated = end;

      // 0 = sin empezar, 1 = trazo completo
      double progress;
      if (time <= start) {
        progress = 0;
      } else if (time >= end || time > drawSeconds) {
        progress = 1;
      } else {
        progress = _easeInOutCubic((time - start) / part.duration);
      }

      // Relleno de las letras, una vez terminado su trazo
      if (part.filled) {
        final f = ((time - end) / _fillSeconds).clamp(0.0, 1.0);
        if (f > 0) {
          fillPaint.color = const Color(0xFFFFFFFF).withValues(alpha: f);
          canvas.drawPath(part.path, fillPaint);
        }
      }

      if (progress <= 0) continue;

      strokePaint.strokeWidth = part.strokeWidth;
      final result = _partialPath(part.path, part.length * progress);
      canvas.drawPath(result.path, strokePaint);

      if (progress < 1 && result.tip != null) penPos = result.tip;
    }

    // Lápiz brillante en la punta del trazo activo
    if (penPos != null) {
      final glow = Paint()
        ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.9)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(penPos, 22, glow);
      canvas.drawCircle(
        penPos,
        22,
        Paint()..color = const Color(0xFFFFFFFF).withValues(alpha: 0.95),
      );
    }
  }

  /// Equivalente al stroke-dashoffset del SVG: devuelve el tramo del
  /// path (a través de todos sus subpaths) hasta [distance].
  ({Path path, Offset? tip}) _partialPath(Path source, double distance) {
    final out = Path();
    Offset? tip;
    double remaining = distance;

    for (final metric in source.computeMetrics()) {
      if (remaining <= 0) break;
      final take = math.min(metric.length, remaining);
      out.addPath(metric.extractPath(0, take), Offset.zero);
      tip = metric.getTangentForOffset(take)?.position;
      remaining -= metric.length;
    }
    return (path: out, tip: tip);
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.time != time;
}
