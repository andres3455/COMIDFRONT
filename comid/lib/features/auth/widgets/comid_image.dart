import 'package:material_ui/material_ui.dart';
import 'dart:ui' as ui;

class ComidImage extends StatelessWidget{
  const ComidImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/comid.png',
      width: 2000,
      height: 2000,
      filterQuality: ui.FilterQuality.high,
    );
  }
}