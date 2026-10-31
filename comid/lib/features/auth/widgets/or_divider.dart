import 'package:material_ui/material_ui.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key, this.text = 'O continúa con tu correo'});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        const Expanded(child: Divider()),
        Text(text, style: Theme.of(context).textTheme.labelSmall),
        const Expanded(child: Divider()),
      ],
    );
  }
}