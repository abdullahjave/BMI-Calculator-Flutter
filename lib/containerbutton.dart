import 'package:flutter/material.dart';

class ContainerButton extends StatefulWidget {
  const ContainerButton({super.key, this.iconss, this.label = ''});

  final String label;
  final Icon? iconss; // Optional Icon

  @override
  State<ContainerButton> createState() => _ContainerButtonState();
}

class _ContainerButtonState extends State<ContainerButton> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.iconss != null) widget.iconss!, // Only display if icon is not null
        const SizedBox(
          height: 8,
        ),
        Text(
          widget.label,
          style: const TextStyle(
            color: Color(0xFF8D8E98),
            fontSize: 20,
          ),
        ),
      ],
    );
  }
}
