import 'package:flutter/material.dart';

class Floatingbuttons extends StatefulWidget {
  final VoidCallback ifPressed;
  final Icon icon;

  const Floatingbuttons({super.key, required this.ifPressed, required this.icon});

  @override
  State<Floatingbuttons> createState() => _FloatingbuttonsState();
}

class _FloatingbuttonsState extends State<Floatingbuttons> {
  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Transform.scale(
        scale:
            1.3, // Adjust this value to scale the button (1.0 is normal size, 1.5 is 50% bigger)
        child: FloatingActionButton(
          onPressed: widget.ifPressed,
          child: widget.icon,
        ),
      ),
    );
  }
}
